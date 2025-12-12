import { TurboModule, TurboModuleRegistry } from 'react-native';

export interface Spec extends TurboModule {
  DecreaseBrightness: () => void;
  IncreaseBrightness: () => void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('NativeBrightness');
