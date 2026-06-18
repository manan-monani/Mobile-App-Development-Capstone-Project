import 'dart:html' as html;

void triggerNotification(String title, String body) {
  if (html.Notification.permission != "granted") {
    html.Notification.requestPermission().then((permission) {
      if (permission == 'granted') {
        html.Notification(title, body: body);
        print('Web Notification: permission granted. Notification sent.');
      } else {
        print('Web Notification: permission denied.');
      }
    });
  } else {
    html.Notification(title, body: body);
    print('Web Notification: sent.');
  }
}
