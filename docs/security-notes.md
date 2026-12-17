# Access rules

Authentication checks identity. Authorization checks access to a route.
Spring stops at the first match. The public and admin rules must come before the general API rule.
A missing login gives 401. A student requesting the admin report gets 403 because the role is wrong.

BCrypt gives each password a salt and makes guesses costly. In-memory accounts reset on restart.
A permanent setup needs MySQL tables for users and roles, a repository and a UserDetailsService that reads the stored hashes.
