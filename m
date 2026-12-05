Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442842;
	b=DsXmUQK6sTCUagxl5WUo4X/ol9H+C18JYxXiRpw+gq3PbMk6kYRc8tOhPh5aBur0q5y2
	 8teMHyUJHk2RwSCwIp96Ay5/BCJIopHZPeU60loS8Cd/WInh8hhZwOsjheYKJX/kln0O+
	 THz31+7wV/EE5T8qJNnyvLjpTe6vH7OsDqlkmM6YCLt+eiaMFPJKSBozVaz+Z7FqC9hPy
	 PafI8RB7orvkLT+7w5klZLxdNp73viCl8i/bu1ljr4dMaFC9RvsbELe9A3eIctYcSURHw
	 tbKW0eZ24Hx3wzOusEBjgXB8Dsul+UbiEZTD5f2bqrccPO3hFm6tWM8YaiHPxWDgo2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nV62HtlttzuY6qFeiPLadZRUqdOtYSTemdE90BZstI4=;
	b=hq0vR9LXin7ye6Jd3O7+n75s++kY77Yo/bdu8NyzhcfbP0h9D1cM7FoL59oCSPUkXbXX
	 zIWFF9Tok0nAd/x6QgwM7vxftLt0Dmx7/X7Fs6dHDQIy8CWIfaE4HGUDFNkIeNk3hwL7f
	 NZLRmzSoKyz2HpeGqcKa49ty0ZsUuZOQYzcVqoW98VrWkFr//WLvr9Q9nSfrh7ZQCME9z
	 aMOg/qNPYoUjwbjiXkyaRks0Q3aQ3wwi+OlLOkZVXFw9YNoFNs6g7AhBJFpge69aW2KoH
	 pd1bZr03VJWViZsRbqIL6tS7k1cEsCzrJtMYzYPCetIeMSPMf+W1CeIQJLgtNZ47lDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF92Leh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83965606A322;
	Sat,  5 Dec 2026 03:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF92Leh7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD6C1F00A07;
	Sat,  5 Dec 2026 03:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442842;
	bh=nV62HtlttzuY6qFeiPLadZRUqdOtYSTemdE90BZstI4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RF92Leh7ZrT65IWiD+jsUANmS23BG0n0XL0YSObmU0nqK04pswDucZVrXtKrFnuto
	 5QNVdJ8sNZum5aUCq0zTSQUowL8PpzhaP9vmPAXLO3+VV4tkPHEcEkPcv9pLotvCSB
	 r7f1Cb1yEVX53YrCQ0Y2TAe6sk2v+T3N2T3wgHGUsrgnU1orPyhAsx3UNRwZ7I0Izh
	 5c4at5VMwBLaJjACz4C1PMEyCKRIGUH7GQN8/Va0x6kWFs5GFMYc8mmqQn8vszV2sP
	 JAAypDE756fKXcArtKzKUyvyBek40FhSV88rGSYZBRvffvw/s4FKUvqIHZ2JnEHfhQ
	 /lnXrMRdl7ndQ==
Message-ID: <sashiko-outbox-251016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 26/28] ioctl: Register the runfd ioctl range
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
In-Reply-To: <20261205032633.1702772-27-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-27-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:53:59 +0000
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
- [Medium] docs: misaligned runfd row in ioctl-number.rst breaks Sphinx
  table parsing
- [Low] docs: commit message misspells RUNFD_GET_NSFD and
  RUNFD_SHARE_NSFD macros
--

commit 12f24bb8c444011258c204f7e19c1be777f577f1
Author: Jarkko Sakkinen <jarkko@kernel.org>

ioctl: Register the runfd ioctl range

This commit registers ioctl magic 0xB9 (sequence numbers 0x00 through
0x0F) for uapi/linux/runfd.h in the ioctl-number documentation table.

> Reserve ioctl magic 0xB9, sequence numbers 0x00 through 0x0F, for
> RUNFS_GET_NFSD and RUNFS_SHARE_NFSD.

[Severity: Low]
The commit message refers to RUNFS_GET_NFSD and RUNFS_SHARE_NFSD, but
include/uapi/linux/runfd.h defines these ioctls as RUNFD_GET_NSFD and
RUNFD_SHARE_NSFD.

> diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documen=
tation/userspace-api/ioctl/ioctl-number.rst
> index dbe4620409999..ee1f8cd048c27 100644
> --- a/Documentation/userspace-api/ioctl/ioctl-number.rst
> +++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
> @@ -385,6 +385,7 @@ Code  Seq#    Include File                           =
                  Comments
>  0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                M=
arvell CN10K DPI driver
>  0xB8  all    uapi/linux/mshv.h                                         M=
icrosoft Hyper-V /dev/mshv driver
>                                                                         <=
mailto:linux-hyperv@vger.kernel.org>
> +0xB9  00-0F  uapi/linux/runfd.h                                       ru=
nfd uAPI

[Severity: Medium]
Does this row start the Comments column one space too early?

"runfd uAPI" begins inside the single-space column margin separating
Include File and Comments, which causes make htmldocs to fail with a
malformed table error.  Adding one space after uapi/linux/runfd.h
aligns it with the surrounding entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D26
