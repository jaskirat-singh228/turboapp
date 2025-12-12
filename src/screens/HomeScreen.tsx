import React from 'react';
import { Button, Text } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import NativeLocalStorage from '../specs/NativeLocalStorage';
import NativeLogger from '../specs/NativeLogger';

const HomeScreen = () => {
  const [value, setValue] = React.useState<string>('');

  const saveData = async () => {
    NativeLocalStorage.setItem('myValue', 'USER_DATA');
  };

  const readData = async () => {
    const value = NativeLocalStorage.getItem('USER_DATA');
    console.log('Value ==> ', value);
    setValue(value ?? '');
  };

  return (
    <SafeAreaView>
      <Text>{value ?? ''}</Text>
      <Button title="Save Data" onPress={saveData} />
      <Button title="Read Data" onPress={readData} />
      <Button
        title="Native Logger"
        onPress={() => {
          NativeLogger.log('Hello from Native Logger');
        }}
      />
    </SafeAreaView>
  );
};

export default HomeScreen;
