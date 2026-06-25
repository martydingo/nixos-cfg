{ ... }:
{
  users.users.marty = {
    isNormalUser = true;
    hashedPassword = "$y$j9T$/J2nu..BiZMB4Dm7rNH8i1$KWL5yNxwq6nyjEDGi29XOspD4AabkPDZPEys2.4jvR/";
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIML+uHvahZ4wi5EKGySzJPbnRhIqoOfrNmA2GTrfO+Ug marty@dingo.foo"
    ];
    extraGroups = [
      "wheel"
      "pipewire"
      "docker"
    ];
  };
}
