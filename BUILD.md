# Guia de Build e Release - Passe Bem App

Este guia explica como construir e lançar novas versões do aplicativo Passe Bem para Android.

## Pré-requisitos

- Flutter SDK instalado (versão 3.3.0 ou superior)
- Android Studio ou Android SDK configurado
- Keystore de assinatura (já configurado em `~/upload-keystore.jks`)

## Estrutura do Projeto

- **Pacote Android**: `mz.co.passebem2`
- **Nome do App**: Passe Bem
- **Keystore**: `~/upload-keystore.jks`
- **Alias da Chave**: `upload`
- **Senhas**: `android` (store e key)

## Passos para Lançar uma Nova Versão

### 1. Atualizar a Versão do App

Edite o arquivo `pubspec.yaml`:

```yaml
version: 1.0.1+2  # Aumente o versionCode (+2) e versionName (1.0.1)
```

### 2. Preparar o Ambiente

```bash
# Limpar cache antigo
flutter clean

# Baixar dependências
flutter pub get

# Verificar se tudo está OK
flutter doctor
```

### 3. Testar o App

```bash
# Executar em modo debug
flutter run

# Ou especificamente no Android
flutter run -d android
```

### 4. Construir o App Bundle (AAB) para Release

```bash
# Construir AAB assinado
flutter build appbundle --release
```

O arquivo será gerado em:
`build/app/outputs/bundle/release/app-release.aab`

### 5. (Opcional) Construir APK para Testes

```bash
# Construir APK assinado
flutter build apk --release
```

O arquivo será gerado em:
`build/app/outputs/flutter-apk/app-release.apk`

## Upload para Google Play Store

1. Acesse o [Google Play Console](https://play.google.com/console/)
2. Selecione seu app "Passe Bem"
3. Vá para "Release" > "Produção" (ou Beta/Alpha para testes)
4. Faça upload do arquivo `app-release.aab`
5. Adicione notas da versão
6. Envie para revisão

## Configuração de Assinatura

A assinatura já está configurada em `android/app/build.gradle`:

```gradle
signingConfigs {
    release {
        keyAlias 'upload'
        keyPassword 'android'
        storeFile file(System.properties['user.home'] + '/upload-keystore.jks')
        storePassword 'android'
    }
}
```

## Importante

- **Nunca perca o keystore!** Guarde `~/upload-keystore.jks` em local seguro
- Todas as futuras versões devem usar o mesmo keystore
- Use AAB para Play Store, APK apenas para distribuição direta
- Sempre teste em dispositivo real antes do release

## Solução de Problemas

### Erro "Version code 1 has already been used"
A Play Store não aceita o mesmo `versionCode` duas vezes. Sempre incremente a versão:
```yaml
# pubspec.yaml
version: 1.0.1+2  # Formato: versionName+versionCode
```
O número após o `+` é o `versionCode` (deve ser maior que o anterior).

### Erro de Conexão API em Produção
Se o app não conecta à API após publicar (mas funciona em desenvolvimento):

**Causa**: Android 9+ bloqueia tráfego HTTP por padrão em apps de produção.

**Solução**: Network Security Config já está configurado em `android/app/src/main/res/xml/network_security_config.xml` para permitir conexões HTTP aos domínios da API.

Verifique se o `AndroidManifest.xml` tem:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
```

E no `<application>`:
```xml
android:networkSecurityConfig="@xml/network_security_config"
```

### Erro de AGP Incompatível
Se houver erro de versão do Android Gradle Plugin:
- Verifique `android/settings.gradle` (deve ser AGP 8.2.1)
- Verifique `android/gradle/wrapper/gradle-wrapper.properties` (Gradle 8.2.1)

### Erro de Pacote
Certifique-se que:
- `android/app/build.gradle` tem `applicationId "mz.co.passebem2"`
- `android/app/src/main/kotlin/mz/co/passebem2/MainActivity.kt` existe
- Imports no código usam `package:passebem`

## Contato

Para dúvidas, contate a equipe de desenvolvimento.</content>
<parameter name="filePath">/Users/joaomuchunja/Documents/euler/passebem_flutter_updated/BUILD.md