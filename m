Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622457;
	b=MjMYXmvlww40bMYqhBtO6DcOeKtVImSHFqdqmlC0gKyZuRBHTacQLje495zmgT01ne1x
	 sYW1MkTLH33ECWBmNToYcBYo5r5UuK+bLMlx9pW333Tt7WQqAgPDoURtTrGFseltwK4TZ
	 Bti8KslaZWjF57s6u3IfvkjnU1Ni5d/u1WYhgKLV7ikoGOksH58wGX73NDYRPygV2FSjT
	 cbC4DD0Mx++0MvmB6MDF5Z6qiLrGocYqjN91byb5o7ULwy9ncIameJr3RjrYz5hLAypq7
	 5Pn16Pt6nn3whKBEkRGyatn/K4rNNp6qnxaFNsjamCYFNgd7uf0BTYHpmJdo2dYKDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9K4TN3GPTfLWSLdaKOAxj5xJmYIvGFD3hv0VFGX9Jqw=;
	b=AIPZCtzN2guWVWW/GsvVzQSB48JgwPK267v3N3hbxUmJrdVcPw7NBHBWeUOFM2dp6MYK
	 2a8XsmcGNDU1vOShGU6nC/Y1jcF7D1JDpeOAXxMmVZnFXjI9X2qxrXLG7vFlneoYXPKTG
	 O0Nmn4lRypI4u+3K7QgnR69EO34VRebEXfAXnC62UlBYi5/VXjLWrdLxCxD1kGg9tTtGd
	 ac1zyiZpV5GTP8ZRVAdIYPKVUY/l6CksdFC8EtuCkYao96InfEPg5LyyTuUVixKni1t0/
	 fw7HT1+LSjh6JGMKzWbAamw5wmxHSq+/HwSmBLbaa1G8RRLebWigaQEKSPRltoF778Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPbUgavi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFEA606A31D;
	Mon,  7 Dec 2026 05:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPbUgavi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F881F00936;
	Mon,  7 Dec 2026 05:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796622457;
	bh=9K4TN3GPTfLWSLdaKOAxj5xJmYIvGFD3hv0VFGX9Jqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MPbUgavigvOI0Ww1hbUGE9SqLOAjRf/ohWcXMBqjbVBdwZYrdJmcp0J7dHDtd1R4M
	 0yPxPp3eCUITYbyK0WHwLcCUDUYs6UnnpdQPBHMmiCTNwji6MTUFi3VD2VDAtGKzZe
	 7kVIXwcRDOfU+73EOuAd6BekoGt3mA/6Bda03Sta2QGX7qdqce0h0pDEYvz65tpBmy
	 5MspcoFkKYkDb+1DWu/Dz+dtqPTecCQCKuDWXla03PLmP4S78/06MJ4eg+G6snRBSa
	 rfaanHVZua/NAG7av7/yWEzMwsVyExPX21XJ2HQvIxTJVWQmh2CYGr/4HE3+F0m/Rb
	 kJrCwYk0t5mjA==
Message-ID: <sashiko-outbox-253374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 04/29] mount: Enforce mount_too_revealing() for
 foreign mntns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261207044042.3902629-5-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-5-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:47:34 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mount: global mount_lock spinlock held across O(N)
  mnt_already_visible() walk
--

commit ea9fd14cc74980a6aa15e987e194e8419384437b
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Enforce mount_too_revealing() for foreign mntns

This commit enforces mount_too_revealing() checks when the caller lacks
CAP_SYS_ADMIN in its current mount namespace, rejects chrooted callers in
foreign mount namespaces, and takes mount_lock while inspecting mount
flags in mnt_already_visible().

> diff --git a/fs/namespace.c b/fs/namespace.c
> index e762174ea2e13..8039935db8d85 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -6590,6 +6590,7 @@ static bool mnt_already_visible(struct mnt_namespac=
e *ns,
>  		return false;
> =20
>  	guard(namespace_shared)();
> +	guard(mount_locked_reader)();
>  	hlist_for_each_entry(mnt, &ns->mnt_visible_mounts, mnt_ns_visible) {
>  		const struct super_block *sb_visible =3D mnt->mnt.mnt_sb;
>  		struct mount *child;

[Severity: Medium]
Does holding mount_locked_reader across the entire mnt_already_visible()
walk introduce avoidable contention on the global mount_lock spinlock?

mount_locked_reader acquires read_seqlock_excl(&mount_lock), taking the
host-wide spinlock with preemption disabled across both the outer
ns->mnt_visible_mounts loop and the inner mnt->mnt_mounts child walk.

In a namespace with many procfs/sysfs or child mounts (up to
sysctl_mount_max), this serializes concurrent userns mounts and contends
with all system-wide mount_lock writers and exclusive readers.

Since namespace_shared already keeps the mount lists and MNT_LOCKED
stable, could mnt_already_visible() sample mnt->mnt.mnt_flags per
matching mount with a lockless read_seqbegin()/read_seqretry() loop on
mount_lock instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D4
