Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617727;
	b=Ufgg+VpwgKWwAb6dzK9NnMrRSoKX9382i8+D8TAL/UJyu+f4FChV0KfiK6CttdAQedDy
	 uLhK0za12ryHmm8HYVIfh5q4Ufsj7mLA2fSejdN6BDaZMZOjeGqf+Nf8dsd7tINwascop
	 QYoCxM1KgYuHvW8agu4gTLbi8hMxdsayes93UCIJIhwwrf775R+98vP61wEl3+J+Rje83
	 PWRliNGq/GdFVFpfJeHTLk5Shy7vHLrY/RWgJTlLUDrnyH1PYQrhGhTFK6jsw0EWXDvrN
	 wv2wBlMz/kgL60JgEO15Sk6pAz2fV9moszAMpjcSF1EuJzL+jX4GTJltRINJqDV0Inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617727;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rEhJkXT87Ze5x+QRk8CXleBu3r6mW85+czeVlytS01A=;
	b=FPe/k7zWeh2v90L0yA/kjf8SaghRZUNZbragvHOCxLICtMCC1J3oHJIpL6TX8qRvJO+X
	 L16t/ys75n6in4yoxbT8cpnC58vK+oG3QelWIa8KuL6zfXSNMMJz3WH9SbucMoc9VdLcV
	 gsiPeTZ6ZrPjCeHvuR392qsgBorvzlQXHgZzOsOTDB4wWmcfWBuc4X1kCUVKVNFiB5Lgr
	 iAD0ionyCgOidj5yVSrCW+HCHkhAecTzyWvIId0Uhcalu+2Yglbjc7zJKxbAkXOvHFkm0
	 cg1XD3I62R7QediLHI8TqNfSRI400k1iUdMpaSl5JXNx5Nu2K5dNGLXNFBmLCY+Wfcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=pVR2N6wK;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E1B606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=pVR2N6wK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798617723; x=1798876923;
	bh=rEhJkXT87Ze5x+QRk8CXleBu3r6mW85+czeVlytS01A=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=pVR2N6wK6qyalm1q7owTmBf3edRm/EGBW5Wfmz/qvMdLat92UIbd583IV/4ALURy2
	 Cw7T/oICfymqrefRaWs83VeKmdq9gnciCNvj72GAhxD3+DkZU0pENwZ/nOqrNiO9wv
	 y6yDEkiJpW75NANd8oqZbPxocxSMQq3eFvDfWdkDXUAhj4De2H9d/hT2JcGqErDsL/
	 waF3YGmLsJeom0gbRAAjYpzyKuzQijjHn6pvxBw0rokJNmnuXN7cMsg9AC9p6YXFk0
	 WlcjAB7RqQsBtOMReYysVXDMlqAzCJzQW3PRhna36BfR3jZj8kbx/7/e2ewnb2Izki
	 26QcrKuFke/jw==
Date: Wed, 30 Dec 2026 08:02:01 +0000
To: sashiko-reviews@lists.linux.dev
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] selftests/bpf: test End.DT6 decapsulation in End.BPF
Message-ID: <sLeaDuQ1ICIzErOYM757L-L-fmHITKAlnpGACzjU7VBIb2lEf2j4cPF8OnSLb9AjPZ-4vJb1qP5cX5NwSBwldiZjU7KXPimHdoGS6q_HFN8=@proton.me>
In-Reply-To: <sashiko-outbox-291252@kernel.org>
References: <20261228163024.2263747-0-leegun25@proton.me> <20261228163024.2263747-3-leegun25@proton.me> <sashiko-outbox-291252@kernel.org>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 8ca899c362548154cb4a25146de39a833ddd31e4
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, December 29th, 2026 at 16:31, sashiko-bot@kernel.org <sashiko-b=
ot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] selftests/bpf: linux/seg6.h included before libc headers
>   breaks musl builds
> - [Low] selftests/bpf: non-conforming multi-line comment style in
>   run_lwt_seg6local()
> --
>=20
> commit 78d22a69c3b940df045cd60d05ba529fc8af05e2
> Author: Lee Keon-Hyeong <leegun25@proton.me>
>=20
> selftests/bpf: test End.DT6 decapsulation in End.BPF
>=20
> This commit adds two local-delivery End.DT6 subtests (end_dt6_local and
> end_dt6_ip6cb) to the lwt_seg6local BPF selftest alongside the existing
> forwarding test.
>=20
> > diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c b/t=
ools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> > index 1b25d5c5f8fb8..47b9f73b2d7eb 100644
> > --- a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> > +++ b/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
>=20
> [ ... ]
>=20
> > +#include <linux/seg6.h>
> > +
> >  #include "network_helpers.h"
> >  #include "test_progs.h"
>=20
> [Severity: Medium]
> Does including <linux/seg6.h> before "network_helpers.h" and "test_progs.=
h"
> break builds against musl libc?
>=20
> <linux/seg6.h> pulls in <linux/in6.h> and <linux/libc-compat.h> before
> <arpa/inet.h> and <netinet/in.h> are included by the selftest headers.  O=
n
> musl libc, this causes <linux/in6.h> to define struct in6_addr, struct
> sockaddr_in6, and struct ipv6_mreq before <netinet/in.h> defines them
> unconditionally, failing the build with struct redefinition errors.
>=20
> Moving #include <linux/seg6.h> after "network_helpers.h" and "test_progs.=
h"
> avoids the conflict.

Confirmed with musl 1.2.6. Moving <linux/seg6.h> after the selftest headers=
 fixes the build.

I'll address both issues in v4.

pw-bot: cr

>=20
> [ ... ]
>=20
> > +=09if (test =3D=3D DT6_IP6CB) {
> > +=09=09/* The raw socket may also receive the IPv6 header
> > +=09=09 * if the transport header has not been fixed.
> > +=09=09 */
>=20
> [Severity: Low]
> BPF code uses the modern kernel multi-line comment style with the opening
> /* on its own line.
>=20
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228163024.22=
63747-0-leegun25@proton.me?part=3D3
> 
