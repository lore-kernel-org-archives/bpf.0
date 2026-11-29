Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795914899;
	b=i24N0GY5NWGD7itc2Oo/mMXyWBt5tYMgNQ15XWZ11/ZGsDjKIkGs6gFhf002suklyG5V
	 WQvZo7ODnI6n50QbfhcIwHGkI49qyWtlvg8AkJgi/MHsy2LJfWmjbhHSQCOg3WnFYFsO7
	 lUiYrDM5a+fltOHlZ+M5CmZIe0tIhzyc1kLO53ArUXC1Ij3n+pEUQC5WI9FCgMhW6dy18
	 WzBNquoE/gYKhnFPxz51CVumBwZaRbBAf8TjOfA7UX/gHYDtjSwJwS2j9W9gck2vfDolY
	 zYbRC+XvjU/sgP3Ehwy3eco2o6epQaGL58hY2PXT2xHC4xe2EvTRoefST8lgEfzHs+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795914899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pbElbA1p1LidNbg5WvykTdeRF5poQjH/Ylep92+i628=;
	b=yX1QYAA6bTvcwXKdWxiukh78ITQFujwIvIAo9WfE4bREy+M8zUn059x0cVl1BRvhCQx+
	 vbW+rjeIvzgWLzwDIG69l9x9vaPauNwdEsRmFe/HlszhbggX3gfd9rbFKRy4pigfaGmys
	 qIghf6zp433rPOCLc6/rX9lyTxyXs97rmSGLnd7v+vBCufnRGrkfduC7CXsFdnNlaZ4FH
	 haiXl7GM/fy0hZC6bNTFRZz7dceVFpCmswqqlruZXys0O+E+o2AdzYK1qi1pd4SueEzB7
	 BSBWUXuElPY56UujutgmF2dhvwXjxarsXaKW/VEix8IzZ06mwgT81E75uOUqTmIgZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXGiQCeV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B4F61606A326;
	Sun, 29 Nov 2026 01:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXGiQCeV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 88B5C1F0089A;
	Sun, 29 Nov 2026 01:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795914899;
	bh=pbElbA1p1LidNbg5WvykTdeRF5poQjH/Ylep92+i628=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EXGiQCeVnYpmwktbF5SktjIGffej4WcTRO1z6J9EVy3BnmmGIV10P484pcEUz2Nxn
	 tlUVQNbsjDZdHZ4EzhywXlruuXR9vjRmTCWtK3m8kPbTEzgbGw5UfZY6XOFAgDbH0N
	 v6C560SHn4oHBqmBETKFchVJiut0qhc8QNPh5NtIrew+LF8jka/g6z3ENue3PW1HMT
	 QpIfFW6A0ZYPxub04WvoofC7gHarObp3jB4w/keO9yvNxZkbCv6aGOR8RI6AGtAvle
	 YUzz+uDvYCP+OvdEsnIYgYnQ0pl9F8ppwOrVnozFyFb9U23mKwMZVyxNEQou6CXahO
	 gZcurtP/h8+SQ==
Date: Sun, 29 Nov 2026 03:14:55 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v8 09/29] apparmor: Mediate MOVE_MOUNT_CLONE as
 recursive bind
Message-ID: <awt8jz8MO1e1m0WF@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-10-jarkko@kernel.org>
 <sashiko-outbox-239173@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-239173@kernel.org>

On Sun, Nov 29, 2026 at 12:11:08AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] apparmor: aa_move_mount() fails with -EACCES on foreign
>   target_mnt_ns to_path

I think this could be resolved with a new path flag:

diff --git a/security/apparmor/include/path.h b/security/apparmor/include/path.h
index 250812a77e11..22f420d54950 100644
--- a/security/apparmor/include/path.h
+++ b/security/apparmor/include/path.h
@@ -23,6 +23,7 @@ enum path_flags {

        PATH_DELEGATE_DELETED = 0x10000, /* delegate deleted files */
        PATH_MEDIATE_DELETED = 0x20000,  /* mediate deleted paths */
+       PATH_TARGET_MNTNS = 0x40000,     /* resolve path in target mntns */
 };

 int aa_path_name(const struct path *path, int flags, char *buffer,
diff --git a/security/apparmor/mount.c b/security/apparmor/mount.c
index 8d3db6bfdfb6..2dfe26e99fc1 100644
--- a/security/apparmor/mount.c
+++ b/security/apparmor/mount.c
@@ -231,6 +231,7 @@ static int path_flags(const struct aa_profile *profile, const struct path *path)
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
  * @devinfo: error str if (IS_ERR(@devname))
+ * @pflags: extra path lookup flags for @mntpath
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -239,7 +240,7 @@ static int match_mnt_path_str(struct aa_profile *profile,
                              const struct path *mntpath, char *buffer,
                              const char *devname, const char *type,
                              unsigned long flags, void *data, bool binary,
-                             const char *devinfo,
+                             const char *devinfo, int pflags,
                              struct apparmor_audit_data *ad)
 {
        struct aa_perms perms = { };
@@ -256,8 +257,8 @@ static int match_mnt_path_str(struct aa_profile *profile,

        ad->mnt.type = type;

-       error = aa_path_name(mntpath, path_flags(profile, mntpath), buffer,
-                            &mntpnt, &ad->info, profile->disconnected);
+       error = aa_path_name(mntpath, path_flags(profile, mntpath) | pflags,
+                            buffer, &mntpnt, &ad->info, profile->disconnected);
        if (error)
                return aa_audit_perm_error(&profile->label, AA_MAY_MOUNT,
                                           error, ad, audit_cb);
@@ -294,6 +295,7 @@ static int match_mnt_path_str(struct aa_profile *profile,
  * @flags: mount flags to match
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
+ * @pflags: extra path lookup flags for @path
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -301,7 +303,8 @@ static int match_mnt_path_str(struct aa_profile *profile,
 static int match_mnt(struct aa_profile *profile, const struct path *path,
                     char *buffer, const struct path *devpath, char *devbuffer,
                     const char *type, unsigned long flags, void *data,
-                    bool binary, struct apparmor_audit_data *ad)
+                    bool binary, int pflags,
+                    struct apparmor_audit_data *ad)
 {
        const char *devname = NULL, *info = NULL;
        struct aa_ruleset *rules = profile->label.rules[0];
@@ -322,7 +325,8 @@ static int match_mnt(struct aa_profile *profile, const struct path *path,
        }

        return match_mnt_path_str(profile, path, buffer, devname,
-                                 type, flags, data, binary, info, ad);
+                                 type, flags, data, binary, info,
+                                 pflags, ad);
 }

 int aa_remount(const struct cred *subj_cred,
@@ -346,7 +350,7 @@ int aa_remount(const struct cred *subj_cred,
                return -ENOMEM;
        error = fn_for_each(label, profile,
                        match_mnt(profile, path, buffer, NULL, NULL, NULL,
-                                 flags, data, binary, &ad));
+                                 flags, data, binary, 0, &ad));
        aa_put_buffer(buffer);

        return error;
@@ -384,7 +388,8 @@ int aa_bind_mount(const struct cred *subj_cred,

        error = fn_for_each(label, profile,
                        match_mnt(profile, path, buffer, &old_path,
-                                 old_buffer, NULL, flags, NULL, false, &ad));
+                                 old_buffer, NULL, flags, NULL, false, 0,
+                                 &ad));
 out:
        aa_put_buffer(buffer);
        aa_put_buffer(old_buffer);
@@ -415,7 +420,7 @@ int aa_mount_change_type(const struct cred *subj_cred,
                return -ENOMEM;
        error = fn_for_each(label, profile,
                        match_mnt(profile, path, buffer, NULL, NULL, NULL,
-                                 flags, NULL, false, &ad));
+                                 flags, NULL, false, 0, &ad));
        aa_put_buffer(buffer);

        return error;
@@ -429,6 +434,7 @@ int aa_move_mount(const struct cred *subj_cred,
        char *to_buffer = NULL, *from_buffer = NULL;
        unsigned long mnt_flags = (flags & MOVE_MOUNT_CLONE) ?
                                  (MS_BIND | MS_REC) : MS_MOVE;
+       int pflags = 0;
        int error;
        DEFINE_AUDIT_MOUNT(ad, OP_MOUNT, subj_cred);
        ad.mnt.flags = mnt_flags;
@@ -437,19 +443,25 @@ int aa_move_mount(const struct cred *subj_cred,
        AA_BUG(!from_path);
        AA_BUG(!to_path);

+       if (!our_mnt(from_path->mnt)) {
+               if (flags & MOVE_MOUNT_CLONE)
+                       return -EINVAL;
+               /* moving a mount detached from the namespace */
+               from_path = NULL;
+       }
+
        to_buffer = aa_get_buffer(false);
        from_buffer = aa_get_buffer(false);
        error = -ENOMEM;
        if (!to_buffer || !from_buffer)
                goto out;

-       if (!(flags & MOVE_MOUNT_CLONE) && !our_mnt(from_path->mnt))
-               /* moving a mount detached from the namespace */
-               from_path = NULL;
+       if ((flags & MOVE_MOUNT_T_MNTNS) && !our_mnt(to_path->mnt))
+               pflags = PATH_TARGET_MNTNS;
        error = fn_for_each(label, profile,
                        match_mnt(profile, to_path, to_buffer, from_path,
                                  from_buffer, NULL, mnt_flags, NULL, false,
-                                 &ad));
+                                 pflags, &ad));
 out:
        aa_put_buffer(to_buffer);
        aa_put_buffer(from_buffer);
@@ -526,12 +538,12 @@ int aa_new_mount(const struct cred *subj_cred, struct aa_label *label,
                error = fn_for_each(label, profile,
                                match_mnt(profile, path, buffer, dev_path,
                                          dev_buffer, type, flags, data,
-                                         binary, &ad));
+                                         binary, 0, &ad));
        } else {
                error = fn_for_each(label, profile,
                                match_mnt_path_str(profile, path, buffer,
                                                   dev_name, type, flags, data,
-                                                  binary, NULL, &ad));
+                                                  binary, NULL, 0, &ad));
        }

 out:
diff --git a/security/apparmor/path.c b/security/apparmor/path.c
index 2494e8101538..3443f5a86871 100644
--- a/security/apparmor/path.c
+++ b/security/apparmor/path.c
@@ -116,14 +116,14 @@ static int d_namespace_path(const struct path *path, char *buf, char **name,
        }

        /* resolve paths relative to chroot?*/
-       if (flags & PATH_CHROOT_REL) {
+       if ((flags & PATH_CHROOT_REL) && !(flags & PATH_TARGET_MNTNS)) {
                struct path root;
                get_fs_root(current->fs, &root);
                res = __d_path(path, &root, buf, buflen);
                path_put(&root);
        } else {
                res = d_absolute_path(path, buf, buflen);
-               if (!our_mnt(path->mnt))
+               if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
                        connected = 0;
        }

@@ -143,7 +143,7 @@ static int d_namespace_path(const struct path *path, char *buf, char **name,
                        *name = buf;
                        goto out;
                }
-       } else if (!our_mnt(path->mnt))
+       } else if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
                connected = 0;

        *name = res;
diff --git a/security/apparmor/policy_unpack.c b/security/apparmor/policy_unpack.c
index 24fbce2e4322..0965e2f65509 100644
--- a/security/apparmor/policy_unpack.c
+++ b/security/apparmor/policy_unpack.c
@@ -1244,12 +1244,14 @@ static struct aa_profile *unpack_profile(struct aa_ext *e, char **ns_name)
                goto fail;

        /* path_flags is optional */
-       if (aa_unpack_u32(e, &profile->path_flags, "path_flags"))
+       if (aa_unpack_u32(e, &profile->path_flags, "path_flags")) {
+               profile->path_flags &= ~PATH_TARGET_MNTNS;
                profile->path_flags |= profile->label.flags &
                        PATH_MEDIATE_DELETED;
-       else
+       } else {
                /* set a default value if path_flags field is not present */
                profile->path_flags = PATH_MEDIATE_DELETED;
+       }

        info = "failed to unpack profile capabilities";
        if (!aa_unpack_cap_low(e, &rules->caps.allow, NULL))

Br, Jarkko
