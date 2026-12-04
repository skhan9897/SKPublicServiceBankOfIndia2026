package com.skpublicservicebankofindia.util;

import android.content.Context;
import android.speech.tts.TextToSpeech;

import java.util.Locale;

public class PaymentVoiceAnnouncementManager implements TextToSpeech.OnInitListener {

    private static PaymentVoiceAnnouncementManager instance;
    private TextToSpeech tts;
    private boolean isInitialized = false;

    public static synchronized PaymentVoiceAnnouncementManager getInstance(Context context) {
        if (instance == null) {
            instance = new PaymentVoiceAnnouncementManager(context.getApplicationContext());
        }
        return instance;
    }

    private PaymentVoiceAnnouncementManager(Context context) {
        tts = new TextToSpeech(context, this);
    }

    @Override
    public void onInit(int status) {
        if (status == TextToSpeech.SUCCESS) {
            int result = tts.setLanguage(new Locale("en", "IN"));
            if (result != TextToSpeech.LANG_MISSING_DATA && result != TextToSpeech.LANG_NOT_SUPPORTED) {
                isInitialized = true;
            }
        }
    }

    public void announcePaymentSent(double amount, String receiverName) {
        if (!isInitialized || tts == null) return;
        String text = "Payment successful. Rupees " + (int) amount + " sent successfully.";
        tts.speak(text, TextToSpeech.QUEUE_FLUSH, null, "SKPSBI_SENT_" + System.currentTimeMillis());
    }

    public void announcePaymentReceived(double amount, String senderName) {
        if (!isInitialized || tts == null) return;
        String text = "Payment received. Rupees " + (int) amount + " credited successfully.";
        tts.speak(text, TextToSpeech.QUEUE_FLUSH, null, "SKPSBI_RECV_" + System.currentTimeMillis());
    }

    public void announcePaymentFailed() {
        if (!isInitialized || tts == null) return;
        String text = "Payment failed. Please check your transaction history.";
        tts.speak(text, TextToSpeech.QUEUE_FLUSH, null, "SKPSBI_FAIL_" + System.currentTimeMillis());
    }

    public void shutdown() {
        if (tts != null) {
            tts.stop();
            tts.shutdown();
        }
    }
}
