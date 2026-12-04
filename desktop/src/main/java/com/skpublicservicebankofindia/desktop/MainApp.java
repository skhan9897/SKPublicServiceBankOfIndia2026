package com.skpublicservicebankofindia.desktop;

import javafx.application.Application;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.image.Image;
import javafx.stage.Stage;

import java.io.InputStream;

public class MainApp extends Application {

    private static Stage primaryStage;

    @Override
    public void start(Stage stage) throws Exception {
        primaryStage = stage;
        primaryStage.setTitle("SK Public Service Bank of India - Desktop Banking");

        try {
            InputStream iconStream = getClass().getResourceAsStream("/com/skpublicservicebankofindia/desktop/images/logo.png");
            if (iconStream != null) {
                primaryStage.getIcons().add(new Image(iconStream));
            }
        } catch (Exception ignored) {}

        showSplashScreen();
    }

    public static void showSplashScreen() {
        try {
            FXMLLoader loader = new FXMLLoader(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/fxml/splash.fxml"));
            Parent root = loader.load();
            Scene scene = new Scene(root, 640, 420);
            scene.getStylesheets().add(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/css/style.css").toExternalForm());

            primaryStage.setScene(scene);
            primaryStage.setResizable(false);
            primaryStage.show();
        } catch (Exception e) {
            e.printStackTrace();
            showLoginScreen();
        }
    }

    public static void showLoginScreen() {
        try {
            FXMLLoader loader = new FXMLLoader(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/fxml/login.fxml"));
            Parent root = loader.load();
            Scene scene = new Scene(root, 960, 680);
            scene.getStylesheets().add(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/css/style.css").toExternalForm());

            primaryStage.setScene(scene);
            primaryStage.setResizable(true);
            primaryStage.show();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void showCustomerDashboard() {
        try {
            FXMLLoader loader = new FXMLLoader(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/fxml/customer_dashboard.fxml"));
            Parent root = loader.load();
            Scene scene = new Scene(root, 1180, 780);
            scene.getStylesheets().add(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/css/style.css").toExternalForm());

            primaryStage.setScene(scene);
            primaryStage.show();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void showAdminDashboard() {
        try {
            FXMLLoader loader = new FXMLLoader(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/fxml/admin_dashboard.fxml"));
            Parent root = loader.load();
            Scene scene = new Scene(root, 1200, 800);
            scene.getStylesheets().add(MainApp.class.getResource("/com/skpublicservicebankofindia/desktop/css/style.css").toExternalForm());

            primaryStage.setScene(scene);
            primaryStage.show();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void main(String[] args) {
        launch(args);
    }
}
