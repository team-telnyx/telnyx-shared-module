Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.8'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.8/TelnyxSharedModule-0.2.8.xcframework.zip', :sha256 => '30b80ec2767da3c71cc13f2c4d6fc7e941463e30e0c7003dad741ab49d09380c' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
