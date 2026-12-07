Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648265;
	b=V3yLlkrBcFup6MngUyUqnTUBpGnKSB0kdLbZyoK2/hKF+EXz/dMmtDZHYUVXg6G4NMKZ
	 YSNESrfXnKci2LrBhE1D3WVcdP/0nuAssj8U3Nw5HEPn06fq0Xd80IbrOKkgCVyFcBllw
	 4DoEr6k8XaPo1pwLKz667vaB1cGYqDOSa5cu92SLv0VyE58QJkCxVNsaiz+K4s8hptajc
	 PLqHoWI35z9sQyhqXtE+Wvn4zZsqT3E9URJlkcXVxQNRYde8HuoZUjiVm9GujErHUjx79
	 ofGGtY0tfZdYv2seW3hx02QEQb8vo4ljO/8uB+6e7WMOXwr5PWfHzVVATSqI4/wmzGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EIVFVhcoPffEJfc/VK5/ufX+dfn0FQatYTfbqphTtrU=;
	b=co+oRK2IRkRJAzTR1+p8aMyRrcIwBznyTWzDp+0n3BSr7x6y9mubUxf3Qk4GXkOL7w3j
	 /QIUWjP7lnh/9vYa/K1Nok8PYa822tBbTJ2rh4PPSRULXURbDNSwSSkhKSGkqMaDltdSx
	 J4aJKILFYHiHFetEXCpQ+VMlRcZK/0vb3Y3PGBJ1YY3rs3gymmLuZyzND1YubZSlK1LeD
	 UkrbY6MZQSwnTOHaRv9lNjNE1c78xac1spTCPecGIaqlEzgOBaRSQ9WlyPOM0/Xh3mHbl
	 FOOECQHHoztehxvmW7TY729Z8DYPJLZTkO3Ep390zbEuN8g+Z1KhSxQS5NJViwtZr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MS+sXBBN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C47606A31D;
	Mon,  7 Dec 2026 12:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MS+sXBBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353EC1F00936;
	Mon,  7 Dec 2026 12:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648264;
	bh=EIVFVhcoPffEJfc/VK5/ufX+dfn0FQatYTfbqphTtrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MS+sXBBNsQpa6chvOiqEXR/MjGl0hkv+6EIMOYr19ayVVJ1YS+/+tBCeA829NWy+M
	 RtPPY0u6KxfSA0k2g8ypKjuOc7WkEsHQ2s/H/Wqi2ZKs1FZrLASq9qLIQQRcMTxuwm
	 WQROw7idMt4LOaoqcU9a2XznhbcjQnpPPXk7fPBFwzHUWX+Pvc2cp8v5Bt04doVbYA
	 L8dh9AHiYFq+f7f1+yBFEo1BTO3WWsPanrPDb9jKp45eMOKXqi5uowJ/Yh/pBkoD+b
	 2ugJJyk4IrQySTFMgvKPAojyELuo0rd7DvAmZlIdcwNMaHB+PViMksknsiJazVkTEZ
	 OLDFi1lIVJxoA==
Message-ID: <sashiko-outbox-254074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the
 userspace API manual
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
In-Reply-To: <20261207044042.3902629-29-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-29-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:57:41 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: runfd.rst misstates fsmount() errno for FSMOUNT_NAMESPACE
- [Low] docs: runfd uAPI manual embeds kernel-private enum runfd_state
--

commit 1495de2b72c2197876258c262b40c474ea1a17a9
Author: Jarkko Sakkinen <jarkko@kernel.org>

docs: Include runfd kernel-doc in the userspace API manual

This patch adds a runfd userspace API documentation page with an example
program, pulls in the existing runfd kernel-doc, and links it from the
userspace API index.

> diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/usersp=
ace-api/runfd.rst
> new file mode 100644
> index 0000000000000..a00f8b29a7046
> --- /dev/null
> +++ b/Documentation/userspace-api/runfd.rst

[ ... ]

> +fsmount(2) on a bound context works as follows:
> +
> +- The caller must have ``CAP_SYS_ADMIN`` in the user namespace of the
> +  context.
> +- ``FSMOUNT_NAMESPACE`` is rejected with ``-EINVAL``.

[Severity: Low]
Does fsmount() always reject FSMOUNT_NAMESPACE with -EINVAL on a bound
context?

In fs/namespace.c, SYSCALL_DEFINE3(fsmount) checks CAP_SYS_ADMIN in
current_user_ns() when FSMOUNT_NAMESPACE is set and returns -EPERM before
inspecting fc->run_bound.  Unprivileged callers therefore see -EPERM
rather than -EINVAL.

[ ... ]

> +Lifecycle states
> +----------------
> +
> +.. kernel-doc:: kernel/runfd.c
> +   :identifiers: runfd_state

[Severity: Low]
Should the uAPI reference section pull in enum runfd_state from
kernel/runfd.c?

enum runfd_state is private to kernel/runfd.c rather than exported in
include/uapi/linux/runfd.h, and its kernel-doc references kernel-internal
copy_process().  Publishing it under API reference can mislead userspace
developers into treating it as an exported uAPI type.

The conceptual lifecycle states are already documented in the Lifecycle
section above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D28
