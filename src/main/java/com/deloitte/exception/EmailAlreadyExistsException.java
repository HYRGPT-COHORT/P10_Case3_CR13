package com.deloitte.exception;

public class EmailAlreadyExistsException  extends RuntimeException{
	public enum Flow { SIGNUP, PROFILE_UPDATE }

    private final Flow flow;
    private final String email;

    public EmailAlreadyExistsException(String email, Flow flow) {
        super("Email already exists: " + email);
        this.email = email;
        this.flow = flow;
    }

    public Flow getFlow() { return flow; }
    public String getEmail() { return email; }
}
