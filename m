Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795914025;
	b=aXd/OywWS6GYHPHYgIhUqZnFJpQGq0k4sMZp/Ib9jtoT3i4yN6QAJ2Au746EP60MwxzB
	 sba2tKSVWLmcy2KCCOKJmtO26pmb5uNPZgKX5dBWBJTZcc3pxfNTE+yt7Jp8Xw/3HFwoT
	 bOWgcxS94zexP9MmXNNLWj3i19IWOHjGOTzns0xVOMT5cuYgaYtKeMRQycQUrAnQ4jXmG
	 UH6S9UV5sj+OgDUbUA6XNFuRzOnusnGYffm904y6NHAxYxgZogMo8LiLLBXmuVWisJ4Jf
	 O26h4cGOiDJP/fHHrR2CEZ18J8EnOznF8BV+4M4fsCiTWTFHFRGJ9t1CIMRdqEw/VTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795914025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DKBw8/V0uC/+08GpuGlqZH299L0WfaougQEqBFe3imA=;
	b=EdsD38VBoPyoChGnRPAeDhlQVThbHlQDlKwVLQfsNRT7kBQYmPmNb02C2kiZddgTQLzN
	 kAJXvu4yNccA6aN/rVi9wYkcxdgXuU8anZ0H1zhuxy1Vfa6EdWSk5kBagI4BdpTZPSRW/
	 YRF6pU0kq92h437IwjrmIBLLz51fgUV0O4Vqae7SKnVhqdJRXfGdbw78ac9Ke+v9h20Em
	 rfBdroVVZdZfz5fDOX+xL3LHJTwLycxV11cp0d/1GuZ02xDmlIZ+OUhx4lH03mS39MsUh
	 UNb474r+y8JeZTd+6z/laRgyfRw8mB3TPvOUv8306MOSarRJDPMxvLCpMKHB9izZNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRkT6MqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 38333606A31C;
	Sun, 29 Nov 2026 01:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRkT6MqM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1B2881F000C1;
	Sun, 29 Nov 2026 01:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795914024;
	bh=DKBw8/V0uC/+08GpuGlqZH299L0WfaougQEqBFe3imA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kRkT6MqMyItaT3c8uBvIMnY43xDKBTWzFvVHReOSGxiVd2o9rXZbC87nnI+aI+Se4
	 dCWSjlpeubQr3UvotPyTM0/jkrewFDrllEgH0xL1bFx9TSdvSZKsqUoO6YDnFPjRBC
	 cR/2dOy3eLC6VTuzLajWd8i9NSIaQOIjyW83c+hDmbhij2bXujR8ItSDr7vZp9gCbq
	 i/Ta5h9mxsny/DX7AkpIRV/Y4AZVMmGO2BdpK/qk2I07TUUkNhuKvr8bhF8zPn6PQT
	 fyF7bjWC7gjzrdc1TZw494gsOcqEhZlJwTI66xkNXTjBAOF5XwK1zxo/ciWrjLTGsw
	 FhfKdKfDhs1gw==
Date: Sun, 29 Nov 2026 03:00:20 +0200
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
Subject: Re: [RFC PATCH v8 08/29] mount: Support MOVE_MOUNT_CLONE with
 MOVE_MOUNT_T_MNTNS
Message-ID: <awt5JEL2vMpllhcj@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-9-jarkko@kernel.org>
 <sashiko-outbox-239193@kernel.org>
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
In-Reply-To: <sashiko-outbox-239193@kernel.org>

On Sun, Nov 29, 2026 at 12:28:09AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mount: missing CL_LOCK_SOURCE in do_move_mount() cross-userns
>   clone

I.e., should be:

diff --git a/fs/namespace.c b/fs/namespace.c
index 3308dbbe239a..7aae29833bff 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -3852,9 +3852,11 @@ static int do_move_mount(const struct path *old_path,
                            (old->mnt.mnt_sb->s_flags & SB_NOUSER))
                                return -EINVAL;
                        src_user_ns = old->mnt_ns->user_ns;
-                       copy_flags = (target_mnt_ns->user_ns != src_user_ns) ?
-                                    (CL_SLAVE | CL_COPY_UNBINDABLE) :
-                                    CL_COPY_MNT_NS_FILE;
+                       if (!in_userns(target_mnt_ns->user_ns, src_user_ns))
+                               copy_flags = CL_SLAVE | CL_COPY_UNBINDABLE |
+                                            CL_LOCK_SOURCE;
+                       else
+                               copy_flags = CL_COPY_MNT_NS_FILE;
                        cloned = __do_loopback(old_path, true, copy_flags);
                        if (IS_ERR(cloned))
                                return PTR_ERR(cloned);

Br, Jarkko
