import { TurboModule, TurboModuleRegistry } from 'react-native';

export interface Spec extends TurboModule {
  log(message: string): void;
  logWithLevel(message: string, level: string): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('NativeLogger');
