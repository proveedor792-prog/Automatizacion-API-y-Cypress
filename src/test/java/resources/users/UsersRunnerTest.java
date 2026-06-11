package resources.users;

import com.intuit.karate.junit5.Karate;

class UsersRunnerTest {

    @Karate.Test
    Karate testUsers() {
        return Karate.run("classpath:resources/users").relativeTo(getClass());
    }
}