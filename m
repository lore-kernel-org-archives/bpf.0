Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442727;
	b=yE88jKrIWMhOIcNAfK9P8JNKiwbP7RwLBKlkdv01GePJr1v/CpQtIKH2rjXGCpNKV8O3
	 6aTvt6or2KnCDTpLU1x5WgCY/3nRLUZvBQY3yPdpXLvZoqK0h0IbApigUViaTzwMNkKD5
	 PCCQQo97QuEWMUQNviWcvdopWDaHrqsy42bgcDK8tUPJ62GLtGdUWGyn/HgKfD3IU0HnJ
	 vX6NK18OuDFxJBRgsmV9YA2YF7+vhu969lk1H023lwAijPB1ppHFSvVcn8xDX4x+qOGxC
	 IuqkagWlDzvYPY6PPzgQFQTCJVO4EDzUUgegkLvot/8HVRvhve7WeTBQdGtZgs99MdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yzKiQ7+ygSX6nilcTeRaq4zhXQxxVwKuBRUw2+znJas=;
	b=mMpB6OOW+6R8mzha/v6Rv7N5K0ImitocI+Lx4BkJSwH6dG/40Pp/d5GgKnIms6wcs8WL
	 GsDuwdxSfB3HtYl3zYmid0uLW6+EAAzINLVzrPbFXiXhWh7RlTU0JnmalRlHhKT7QPMmr
	 eU3RZDr08BND5w0b7M4XunLM42O5w29RjBIM+3TEuYyYC3K7fkQnompLfBYyPrjIUpzEp
	 dtz/sg3OTts5tUXIIWjUdviscURB3uJQGW+o8tJCmZTu8KEvVNqcE7/Z2R+Fn7nY1j+zn
	 /t8NvFZwZkLV0nPxD8WfGn30JgXiIXCkSSwBTHEoFx0fB+UEJjIZf60aNfWzZiQwmig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQr0HfgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163A6606A322;
	Sat,  5 Dec 2026 03:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQr0HfgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEBD81F0092B;
	Sat,  5 Dec 2026 03:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442726;
	bh=yzKiQ7+ygSX6nilcTeRaq4zhXQxxVwKuBRUw2+znJas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQr0HfgI2h0NKTrxreijLx0vK0uvNTYnWeZvIH1EcDx9467HMBSCVwT66nSxwgKRp
	 Q/8Oa2Yq/x3YnN44GwXF/QKcj0R9njczbppsnJxDtZt6HVypST8k3VvQSe+uERZG25
	 h6iQW0XI8r7OHbdKki54rs/l0aORXf5n2T6L+3DkCgZj7EGQEbNLa1EYqh+VgZNIVM
	 PNXbL2UH4syCutlu/N2NGJfXw0eUW+2deVLygW2svTCWPc82X9QDAzr0wdLgmJhrZr
	 gZMyhoBrY9ruE0YbNMYcXtD6m1Bbs53oziiPor6fLf2/bNjnxmdAZCW+YXdIqE1rYO
	 ZFarFdQxRu2vA==
Message-ID: <sashiko-outbox-251012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 21/28] ipc/mqueue: Implement ->set_run()
 fs_context operation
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
In-Reply-To: <20261205032633.1702772-22-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-22-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:52:03 +0000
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
- [Low] ipc/mqueue: changelog omits reconfigure change in
  mqueue_init_fs_context()
--

commit ff548e6f31a2bea33cf057d8097e063fe3026897
Author: Jarkko Sakkinen <jarkko@kernel.org>

> ipc/mqueue: Implement ->set_run() fs_context operation
>
> mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
> fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
> delegated by FSCONFIG_SET_RUN and leaving the context bound to the
> caller's IPC namespace.
>
> Wire up mqueue_set_run() to switch ctx->ipc_ns to the target
> run's IPC namespace, update fc->user_ns to match, and mark mqueue
> with FS_RUN_MOUNT.
>
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
Should the commit message also describe the FS_CONTEXT_FOR_RECONFIGURE
change in mqueue_init_fs_context()?

This patch skips setting ctx->ipc_ns and fc->user_ns during
reconfiguration so fc->user_ns keeps the superblock's user namespace
and ctx->ipc_ns stays NULL, which is explained in an inline comment but
not mentioned in the changelog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D21
