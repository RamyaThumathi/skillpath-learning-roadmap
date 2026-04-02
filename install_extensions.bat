@echo off
echo Installing VS Code Extensions for SkillPath Project...
echo.

echo Installing Extension Pack for Java...
code --install-extension vscjava.vscode-java-pack

echo Installing Spring Boot Extension Pack...
code --install-extension vmware.vscode-spring-boot

echo Installing Flutter Extension...
code --install-extension Dart-Code.flutter

echo Installing MySQL Extension...
code --install-extension cweijan.vscode-mysql-client2

echo.
echo All extensions installed successfully!
echo Please reload VS Code (Ctrl+Shift+P -> Reload Window)
pause

