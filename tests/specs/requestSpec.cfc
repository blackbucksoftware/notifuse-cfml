component extends="testbox.system.BaseSpec" {

	function run(){
		describe( "Request URLs...", function(){
			var notifuse = new notifuse( "fake_key", "https://demo.notifuse.com" );
			prepareMock( notifuse );
			makePublic( notifuse, "buildUrl" );

			it( "leave a path without query params as it is", function(){
				expect( notifuse.buildUrl( "https://demo.notifuse.com/api/contacts.count" ) ).toBe( "https://demo.notifuse.com/api/contacts.count" );
			} );

			it( "encode a cursor, so a ""+"" does not arrive as a space", function(){
				// A contacts.list cursor is base64 and can hold '+', '/' and '='.
				var requestUrl = notifuse.buildUrl(
					"https://demo.notifuse.com/api/contacts.list",
					{ workspace_id : "my_ws", cursor : "MjAy+NS0x/Mi0yMn5h=" }
				);
				expect( requestUrl ).toBe( "https://demo.notifuse.com/api/contacts.list?cursor=MjAy%2BNS0x%2FMi0yMn5h%3D&workspace_id=my_ws" );
			} );

			it( "encode emails and leave unreserved characters as they are", function(){
				var requestUrl = notifuse.buildUrl(
					"https://demo.notifuse.com/api/contacts.list",
					{ email : "a.b+news_1~x-y@example.com" }
				);
				expect( requestUrl ).toBe( "https://demo.notifuse.com/api/contacts.list?email=a.b%2Bnews_1~x-y%40example.com" );
			} );

			it( "send booleans and numbers as plain text", function(){
				var requestUrl = notifuse.buildUrl(
					"https://demo.notifuse.com/api/contacts.list",
					{ with_contact_lists : true, limit : 100 }
				);
				expect( requestUrl ).toBe( "https://demo.notifuse.com/api/contacts.list?limit=100&with_contact_lists=true" );
			} );

			it( "send an array as a comma-separated list, each item encoded", function(){
				var requestUrl = notifuse.buildUrl(
					"https://demo.notifuse.com/api/contacts.list",
					{ segments : [ "seg one", "seg&two" ] }
				);
				expect( requestUrl ).toBe( "https://demo.notifuse.com/api/contacts.list?segments=seg%20one,seg%26two" );
			} );
		} );
	}

}
