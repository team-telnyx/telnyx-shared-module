Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.13'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.13/TelnyxSharedModule-0.2.13.xcframework.zip', :sha256 => 'ad2b6ee9825ef4430e225a73001170693aecd120473ca55c3cf9c574ce0231ae' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
