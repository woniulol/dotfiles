# SSH key generation cheat sheet

## 1. Create a key

```sh
ssh-keygen -t ed25519 -C "you@example.com"
```

The `-C` option adds a label to help you identify the key later.

Press Enter for the default path, `~/.ssh/id_ed25519`, if it is unused. If
SSH prompts to overwrite an existing key, answer `n` and rerun with a new
filename, for example:

```sh
ssh-keygen -t ed25519 -C "work laptop" -f "${HOME}/.ssh/id_ed25519_work"
```

After choosing the filename, set a passphrase so someone who obtains the
private key still needs the passphrase to use it.

## 2. Install the public key

For a Git hosting account, copy the output below into the account's SSH keys
settings. Keep the private file `id_ed25519` on your machine.

```sh
cat "${HOME}/.ssh/id_ed25519.pub"
```

For a server where you already have login access, use:

```sh
ssh-copy-id -i "${HOME}/.ssh/id_ed25519.pub" user@server.example.com
```

## 3. Check the key

```sh
ssh-keygen -lf "${HOME}/.ssh/id_ed25519.pub"
ssh -o IdentitiesOnly=yes -i "${HOME}/.ssh/id_ed25519" user@server.example.com
```

Use the matching filename in each command if you created a named key.
