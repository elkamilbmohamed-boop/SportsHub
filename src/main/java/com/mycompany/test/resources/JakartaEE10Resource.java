// Author: Mohamed Elkamil
package com.mycompany.test.resources;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;

// Simple test web service at /resources/jakartaee10.
// NetBeans made this when the Maven project was created.
@Path("jakartaee10")
public class JakartaEE10Resource {
    
    // returns a short message to show the service is running
    @GET
    public Response ping(){
        return Response
                .ok("ping Jakarta EE")
                .build();
    }
}
