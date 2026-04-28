```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.example.calculator">

    <application
        android:allowBackup="true"
        android:icon="@mipmap/ic_launcher"
        android:label="Ø­Ø§Ø³Ø¨Ù"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:supportsRtl="true"
        android:theme="@style/Theme.Calculator">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:screenOrientation="portrait">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>

</manifest>
```

```java
// MainActivity.java
package com.example.calculator;

import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;

public class MainActivity extends AppCompatActivity {

    private TextView display;
    private String currentNumber = "";
    private String operator = "";
    private double firstNumber = 0;
    private boolean isNewOperation = true;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        display = findViewById(R.id.display);
        setupNumberButtons();
        setupOperatorButtons();
        setupClearButton();
        setupEqualsButton();
        setupDotButton();
    }

    private void setupNumberButtons() {
        int[] numberIds = {
            R.id.btn0, R.id.btn1, R.id.btn2, R.id.btn3, R.id.btn4,
            R.id.btn5, R.id.btn6, R.id.btn7, R.id.btn8, R.id.btn9
        };

        View.OnClickListener listener = v -> {
            Button button = (Button) v;
            String digit = button.getText().toString();
            
            if (isNewOperation) {
                currentNumber = "";
                isNewOperation = false;
            }
            
            if (currentNumber.equals("0") && !digit.equals(".")) {
                currentNumber = digit;
            } else {
                currentNumber += digit;
            }
            
            updateDisplay(currentNumber);
        };

        for (int id : numberIds) {
            findViewById(id).setOnClickListener(listener);
        }
    }

    private void setupOperatorButtons() {
        int[] operatorIds = {
            R.id.btnAdd, R.id.btnSubtract, R.id.btnMultiply, R.id.btnDivide
        };

        View.OnClickListener listener = v -> {
            Button button = (Button) v;
            String op = button.getText().toString();
            
            if (!currentNumber.isEmpty()) {
                if (!operator.isEmpty()) {
                    calculate();
                }
                firstNumber = Double.parseDouble(currentNumber);
                operator = op;
                isNewOperation = true;
            }
        };

        for (int id : operatorIds) {
            findViewById(id).setOnClickListener(listener);
        }
    }

    private void setupClearButton() {
        findViewById(R.id.btnClear).setOnClickListener(v -> {
            currentNumber = "";
            operator = "";
            firstNumber = 0;
            isNewOperation = true;
            updateDisplay("0");
        });
    }

    private void setupEqualsButton() {
        findViewById(R.id.btnEquals).setOnClickListener(v -> {
            if (!operator.isEmpty() && !currentNumber.isEmpty()) {
                calculate();
                operator = "";
                isNewOperation = true;
            }
        });
    }

    private void setupDotButton() {
        findViewById(R.id.btnDot).setOnClickListener(v -> {
            if (isNewOperation) {
                currentNumber = "0.";
                isNewOperation = false;
            } else if (!currentNumber.contains(".")) {
                currentNumber += ".";
            }
            updateDisplay(currentNumber);
        });
    }

    private void calculate() {
        if (currentNumber.isEmpty()) return;
        
        double secondNumber = Double.parseDouble(currentNumber);
        double result = 0;

        switch (operator) {
            case "+":
                result = firstNumber + secondNumber;
                break;
            case "-":
                result = firstNumber - secondNumber;
                break;
            case "Ã":
                result = firstNumber * secondNumber;
                break;
            case "Ã·":
                if (secondNumber != 0) {
                    result = firstNumber / secondNumber;
                } else {
                    updateDisplay("Ø®Ø·Ø£");
                    return;
                }
                break;
        }

        // Format result to remove unnecessary decimals
        if (result == (long) result) {
            currentNumber = String.valueOf((long) result);
        } else {
            currentNumber = String.valueOf(result);
        }
        
        updateDisplay(currentNumber);
        firstNumber = result;
    }

    private void updateDisplay(String text) {
        display.setText(text);
    }
}
```

```xml
<!-- activity_main.xml -->
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical"
    android:padding="16dp"
    android:background="#1a1a2e"
    android:layoutDirection="rtl">

    <!-- Display -->
    <TextView
        android:id="@+id/display"
        android:layout_width="match_parent"
        android:layout_height="0dp"
        android:layout_weight="1"
        android:gravity="end|center_vertical"
        android:textSize="48sp"
        android:textColor="#ffffff"
        android:text="0"
        android:padding="16dp"
        android:background="#16213e"
        android:layout_marginBottom="16dp"
        android:maxLines="1"
        android:ellipsize="end" />

    <!-- Buttons Grid -->
    <LinearLayout
        android:layout_width="match_parent"
        android:layout_height="0dp"
        android:layout_weight="3"
        android:orientation="vertical"
        android:weightSum="5">

        <!-- Row 1: Clear, Divide, Multiply, Subtract -->
        <LinearLayout
            android:layout_width="match_parent"
            android:layout_height="0dp"
            android:layout_weight="1"
            android:orientation="horizontal"
            android:weightSum="4">

            <Button
                android:id="@+id/btnClear"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="C"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#e94560"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btnDivide"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="Ã·"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#0f3460"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btnMultiply"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="Ã"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#0f3460"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btnSubtract"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="-"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#0f3460"
                android:layout_margin="4dp" />
        </LinearLayout>

        <!-- Row 2: 7, 8, 9, Add -->
        <LinearLayout
            android:layout_width="match_parent"
            android:layout_height="0dp"
            android:layout_weight="1"
            android:orientation="horizontal"
            android:weightSum="4">

            <Button
                android:id="@+id/btn7"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="7"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btn8"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="8"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btn9"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="9"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btnAdd"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="+"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#0f3460"
                android:layout_margin="4dp" />
        </LinearLayout>

        <!-- Row 3: 4, 5, 6, Equals -->
        <LinearLayout
            android:layout_width="match_parent"
            android:layout_height="0dp"
            android:layout_weight="1"
            android:orientation="horizontal"
            android:weightSum="4">

            <Button
                android:id="@+id/btn4"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="4"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btn5"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="5"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btn6"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="6"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btnEquals"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="="
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#e94560"
                android:layout_margin="4dp" />
        </LinearLayout>

        <!-- Row 4: 1, 2, 3, Dot -->
        <LinearLayout
            android:layout_width="match_parent"
            android:layout_height="0dp"
            android:layout_weight="1"
            android:orientation="horizontal"
            android:weightSum="4">

            <Button
                android:id="@+id/btn1"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="1"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btn2"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="2"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btn3"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="3"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <Button
                android:id="@+id/btnDot"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="1"
                android:text="."
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />
        </LinearLayout>

        <!-- Row 5: 0 (span 2), Empty -->
        <LinearLayout
            android:layout_width="match_parent"
            android:layout_height="0dp"
            android:layout_weight="1"
            android:orientation="horizontal"
            android:weightSum="4">

            <Button
                android:id="@+id/btn0"
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="2"
                android:text="0"
                android:textSize="24sp"
                android:textColor="#ffffff"
                android:background="#533483"
                android:layout_margin="4dp" />

            <View
                android:layout_width="0dp"
                android:layout_height="match_parent"
                android:layout_weight="2" />
        </LinearLayout>

    </LinearLayout>

</LinearLayout>
```

```groovy
// build.gradle (Module: app)
plugins {
    id 'com.android.application'
}

android {
    namespace 'com.example.calculator'
    compileSdk 34

    defaultConfig {
        applicationId "com.example.calculator"
        minSdk 21
        targetSdk 34
        versionCode 1
        versionName "1.0"

        testInstrumentationRunner "androidx.test.runner.AndroidJUnitRunner"
    }

    buildTypes {
        release {
            minifyEnabled false
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
    }
}

dependencies {
    implementation 'androidx.appcompat:appcompat:1.6.1'
    implementation 'com.google.android.material:material:1.11.0'
    implementation 'androidx.constraintlayout:constraintlayout:2.1.4'
    testImplementation 'junit:junit:4.13.2'
    androidTestImplementation 'androidx.test.ext:junit:1.1.5'
    androidTestImplementation 'androidx.test.espresso:espresso-core:3.5.1'
}
```

```xml
<!-- res/values/themes.xml -->
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="Theme.Calculator" parent="Theme.AppCompat.DayNight.NoActionBar">
        <item name="android:statusBarColor">#1a1a2e</item>
        <item name="android:navigationBarColor">#1a1a2e</item>
    </style>
</resources>
```

This is a complete Arabic calculator app ("Ø­Ø§Ø³Ø¨Ù") with:
- RTL layout support for Arabic
- Basic arithmetic operations (+, -, Ã, Ã·)
- Clear button (C)
- Decimal point support
- Error handling for division by zero
- Modern dark theme with purple and red accents
- Portrait orientation lock
- Clean, intuitive interface