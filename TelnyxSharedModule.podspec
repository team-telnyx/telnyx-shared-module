Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.5'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.5/TelnyxSharedModule-0.2.5.xcframework.zip', :sha256 => 'fde7218c2004b0dccea2ae646fe4810f9615019ff73df22bc8e4523dfbde4fc8' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
