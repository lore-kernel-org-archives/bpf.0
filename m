Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443462;
	b=klzwnPdwFLBKb0gBBBYP5cfEFnBHnD1lMDjZunEEXuOtoElPwCX07klCpqlwibCWK9bN
	 BRa9ia3Cp4IWpiorFmk7tti1fTZZrHFocQ04mFxbDpZrfQL/u1Y4Qv+/haIjwvgERV8Ma
	 2Vqj532djCTxOhklmXfseNusn7cS3tbSgGncilk4IlC/90Ab8GQkovhkgkIllQwRRUF+v
	 L3ZoXAGGB2reP2h14rf2DsgIT8ev2gsfrK/HK9wWZW8rEf0cc/tctbm7m23UjcbbNNY/r
	 xMvGlOksxNVQv5ufZM308yt+aoh/xxq06ZIsVYFLUCaYA/lhyO0FVDjUGWQBrsugg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DrQb9akC8Dgt2VtJYV6YPinvL8HJjxtHOxEFGnP7DEw=;
	b=HJ6z056VLaUP74yqav9QFpeftOV77AOTEp1J6eTW59S2rRdKRodUYcOjh/CYmgtglq0r
	 KJ4Tjsn1i9RKSXqEqJjAlWGYktrDLKQ9CtTSr0H/gFVUAkKn97eit6V1Oe+9tYA1sinFU
	 0tXZDYxR9CPWudO5JhJqH79NK1y3oA7RTUpleeuExcXEt4vknKAVP14UysJzHl1RP0MhA
	 dBxMLLKptqUDrkOg424/QEj/6OfBqgOfT/xpkacaYiEXLcxGtEanO/ePkigT3drExT8mQ
	 DRlWNGs+GsunNuHG721D3I4ILc7pk2oqzmbXXiI06rnYb+kV6zSH+X7MWV+RHp/RwBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GckPcJto;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C2C606A6A2;
	Sat,  5 Dec 2026 04:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GckPcJto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7641F0092B;
	Sat,  5 Dec 2026 04:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443461;
	bh=DrQb9akC8Dgt2VtJYV6YPinvL8HJjxtHOxEFGnP7DEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GckPcJtoGeesPpCPnNetTrMu8KZ0dhnks+HiW7959DCRTOvMjKNP+FSWc9sZw1rV4
	 koUiapk0BXo00wX9CmqemoKmBzSt0D4GImXEfnRZF7C6J78uENPiXvX1b1qp9vHglL
	 ol0o+L5h3Nvsv8Wq3+q+xKig2zDYU1UHO7giJHddCP2IwXP8+zPLHYDrvMq5tSFZCz
	 ciSzJ2Y2sgdyLZvSQ7I427SJEVEHyP97Ajr9Tztck5IZwGyE0vFom3XFRa/Igo6qVe
	 J1vdB2jHi+hYVMEtAHI8PQ7MCGghuOHfukbA0Kso5LOuUyKC4P2ksw9a+NwwQ+26wS
	 LrtlqJORLXwrQ==
Message-ID: <sashiko-outbox-251046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the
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
In-Reply-To: <20261205032633.1702772-28-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-28-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:04:17 +0000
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
- [Low] docs: runfd uAPI manual exposes kernel-internal enum and
  userns_set_idmap()
--

commit 2da8b7eab3705fe03d967fc86b270313e166df1d
Author: Jarkko Sakkinen <jarkko@kernel.org>

docs: Include runfd kernel-doc in the userspace API manual

This commit adds Documentation/userspace-api/runfd.rst to pull in
runfd kernel-doc comments and links it from the userspace API index.

> diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/usersp=
ace-api/runfd.rst
> new file mode 100644
> index 0000000000000..db6f2631d97af
> --- /dev/null
> +++ b/Documentation/userspace-api/runfd.rst
> @@ -0,0 +1,77 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +runfd uAPI
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[ ... ]

> +Lifecycle
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +.. kernel-doc:: include/linux/runfd.h
> +   :identifiers: runfd_state

[ ... ]

> +User namespace ID mapping
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
> +
> +.. kernel-doc:: include/uapi/linux/nsfs.h
> +   :identifiers: userns_idmap_extent userns_flags userns_idmap
> +
> +.. kernel-doc:: kernel/user_namespace.c
> +   :identifiers: userns_set_idmap

[Severity: Low]
Should this uAPI manual pull in kernel-internal enum runfd_state and
userns_set_idmap()?

enum runfd_state is defined in include/linux/runfd.h rather than
include/uapi/, so rendering it as a C declaration in the uAPI reference
can mislead userspace developers into treating internal symbols as
exported uAPI.

userns_set_idmap() is a kernel-internal helper taking struct file and
struct user_namespace pointers.  Embedding it exposes an internal
prototype while leaving the ioctl(userns_fd, NS_SET_IDMAP, &map)
interface without a userspace-facing description.

Documenting the lifecycle and NS_SET_IDMAP ioctl via userspace-facing
kernel-doc sections instead would keep the page focused on the exported
uAPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D27
