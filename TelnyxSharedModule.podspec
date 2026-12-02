Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.6'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.6/TelnyxSharedModule-0.2.6.xcframework.zip', :sha256 => '63c22b4acb9f5d48c0ecdb2a338f5eb98135e392ef6746bc946ce768f9b21987' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
