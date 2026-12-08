Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743062;
	b=rEptmcxi+V5F22q0nuqd3aXG3ESF4wD9TDbyBZuF/p/IknjmJ8zKHbBW7trokdUjxVnm
	 nNBi3pHT02p5zd28AeEosojxwBBSHyTgqop/eczwons2KzWOcg9cZ91x1i/nUMP8YQ5WY
	 HsMG2//m8cAxKX/boUai2RqqeD1kvk+nNrlbBCu7gTCP4esCMjB1EgRI7QyCRd+1NemkI
	 FkfUqQcxVpMwJ0IVLwKnfSIi2LMbkqq6CSdKaXel3/26rlKK0b58+obUTYrzg+234GjX3
	 VIs5zr+hwfZ/2zlJgYRnxi+XklEMpvUqhO0eFaTRfH99fKBOeuTgz0rw3TjDHrb7XJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FUErg1rvzxZA3PY7+rG5uzRzjNb66ORA/uw1gQbidTM=;
	b=49CjBipn2NmMZwdLbIhkQNOz8H8O9yCGxZP3y/B0Jj4NIea/exM0fPJtUo9p+WWZo1hf
	 4sMc+Z8bJ7Bz1+Ft0ml7J8NHBfhy87DuiCDbupqg5EonRIDOIJze9WsACv6NkPTPt2zEG
	 1kLB1Ut5CI5bXMDt160fVqay50XKFQzs4BrofuQxhvJfTTUI5IUVfxgStEhLvdrZAXV3b
	 elEk+8pPbo7kdPLKm0C1SAxnYNqeDOEjnWBlwZB/6mdGtHHWGBnFFhJCeokaj8BjcLVq6
	 IB744MwhskKvmwYUoclCydmS30ZRpQpm5K3Wu0vbuiKmqtHnxmawdGkNL2gPThxMaRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoVfDopm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02238606A330;
	Tue,  8 Dec 2026 15:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoVfDopm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5031F00936;
	Tue,  8 Dec 2026 15:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743061;
	bh=FUErg1rvzxZA3PY7+rG5uzRzjNb66ORA/uw1gQbidTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EoVfDopmdfSvSgnLdSxKyYkXH3IX/XizbCaFSqvAgHi7SwEQz6CaWQKAQhbf13stI
	 6qcU6YbQBnP4Dka+Qo8pbyoZNvgOGBnmxvE33OtVRm5KxWeqgkIYUa3NGiIg6JW/yE
	 9GN0Nct33/w2xC2ah/lBupk7K0pGIH44G8x4bDF7JUAdcwBaP7OZ+4zuK7UP9hHxTK
	 8iz125nvZ0lA47Ehy0ZNwA1Wl4wkoolEU2WCjeXf7HanvfWi3jlvLxSAoiPywrpI2c
	 BE9k9OVCl2DwX5mLpUfhi+iSHoANKxXQBGIc9fcGeN3RJcSiJJRUHj0zECv2O+7NsH
	 nMCG52h7A7M2w==
Message-ID: <sashiko-outbox-256872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 17/30] runfd: Add RUNFD_GET_NSFD ioctl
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
In-Reply-To: <20261208144501.1176622-18-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-18-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:17:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] runfd: missing linux/proc_ns.h include breaks build in
  runfd_get_nsfd()
--

commit 1f9e91c970fe79e1a639ecb574de64a54d054d61
Author: Jarkko Sakkinen <jarkko@kernel.org>

runfd: Add RUNFD_GET_NSFD ioctl

This commit adds the RUNFD_GET_NSFD ioctl to open an O_CLOEXEC nsfs file
descriptor for a member namespace of a runfd, exposing open_namespace() in
include/linux/nsfs.h.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index fae612eab7c0d..36e127fe1a657 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> +static long runfd_get_nsfd(struct run *run, unsigned long nstype)
> +{

[ ... ]

> +	if (!is_current_namespace(ns)) {
> +		ret =3D security_namespace_use(ns);
> +		if (ret) {
> +			ns->ops->put(ns);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
Does this dereference of ns->ops fail to build with CONFIG_RUNFD=3Dy?

struct proc_ns_operations is only forward-declared by the headers included
in kernel/runfd.c, so ns->ops->put(ns) fails with an incomplete-type error
and breaks git bisect at this commit.  Moving #include <linux/proc_ns.h>
here from commit "runfd: Add RUNFD_SHARE_NSFD ioctl" would fix the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D17
