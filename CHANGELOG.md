###  0.6.4  (2026-12-17)
- Support webmock 4 and 5: unregistered Twirp requests show a body diff again.

###  0.6.3  (2026-12-17)
- Fix `have_requested`, `have_been_requested` and `make_twirp_request` on Twirp stubs with webmock 3.37 or newer (#130, thanks @aarongough).

###  0.6.2  (2026-11-09)
- Requires Ruby 3.3 or newer.

###  0.6.1  (2026-11-08)
- Requires Ruby 3.2 or newer.
- Fix nested matchers like `with(date: include(year: 0))` not matching default-valued fields on google-protobuf 4.

###  0.6.0  (2025-02-11)
- rspec matcher support
- debug gem

###  v0.5.1  (2024-04-17)
- fix rpc name matching

###  v0.5.0  (2024-04-07)
- codecov upgrade
- drop ruby 2.7 (#65)

###  v0.4.2  (2023-04-05)
- ruby 2 compatibility
- twirp 1.10 compatibility

###  v0.4.1  (2022-12-15)
- protobuf type support
- gemspec cleanup
- build upgrade
- dependabot
- respond to improvement

###  v0.4.0  (2022-11-16)
- .to_return(Twirp::ClientResp)
- revert client class name filter
- unqualified client class filter
- uri matching

###  v0.3.0  (2022-10-28)
- twirpify all the things
- improve refinements
- make_twirp_request rspec matcher

###  v0.2.1  (2022-10-19)
- fix client matching

###  v0.2.0  (2022-10-17)
- improved matching

###  v0.1.2  (2022-10-17)
- improved matching
- test coverage

###  v0.1.1  (2022-10-11)
- test coverage
- error messages
- fix and_return alias
- Update README.md

###  v0.1.0  (2022-10-09)
- dynamic client/rpc lookup

###  v0.0.1  (2022-10-07)
- stub_twirp_request

