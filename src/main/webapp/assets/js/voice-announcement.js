/* SKPublicServiceBankOfIndia Web Speech API Voice Announcement Manager */

function speakText(text) {
    if ('speechSynthesis' in window) {
        window.speechSynthesis.cancel();
        const utterance = new SpeechSynthesisUtterance(text);
        utterance.lang = 'en-IN';
        utterance.rate = 0.9;
        window.speechSynthesis.speak(utterance);
    }
}

function announcePaymentSentWeb(amount) {
    const text = "Payment successful. Rupees " + Math.round(amount) + " sent successfully.";
    speakText(text);
}

function announcePaymentReceivedWeb(amount) {
    const text = "Payment received. Rupees " + Math.round(amount) + " credited successfully.";
    speakText(text);
}

function announcePaymentFailedWeb() {
    const text = "Payment failed. Please check your transaction history.";
    speakText(text);
}
