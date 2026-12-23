Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017679;
	b=xWaqxFZO0U+wwMsKEUe4MHnkv0a+8v4KGfLE0W7lMXUfWC8rsC+XtcHX8NW30Yq6dUIy
	 Wk9Bugv99qcBDcumPmpLIZBHKILc5uY4kvKTr/uhbmZSjO9AYc+7LME2Ft2y4MsbbunJN
	 lzTB0Y85qoTj6PZBsP5nZYK5JArIMkzyO+CbjH3dSCiBT8da1r8i9sm0AyXUv9ThcrXgK
	 5XYMwY5we2m398mj+KcUBqLaixg04dqqZ93EY4fOpdZWvPhlRfGcv5AFIC4jwfTEE5/PN
	 FpWU8Px8d9mIs3CrCdKZOJumBesvS44QqBmUIc3xkHzDHw75ukUmV3dRiXDnK7o8ECw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YcHqxaN8Qk/VltAwrRPjNEtOJwGvBuw+tFcS0o/jUKk=;
	b=zfLMo0cmc+yo7vTDbSE/ajTJVHmUuaIIeJbtqn8nXmTWRu/H9MGiUvN6mud+VxPDeg1Y
	 kQYs5DMSLl5vPp1sW4kDyi2WKNxgVSAgPXgTFcmNLFsvX4cnszfXqmhHWRFACWo+GqAdZ
	 U7uXILBR9Ku9UqGGEq54tAA1YVpOmGXGICg1fPhFW/NqdZZPVTtOUx4WXVi2NJqJC2xtA
	 A92KuFmtdgjzwu7l1KetcA+/5TDgY0zK2n6Cie2+jReLas7NcWwmsyhOP6TeABULtPv3A
	 e9sdz9GPqv3l1cyCKkbgXs6KiG6Iga4/ngRsu44A3MdF2C2E2u0e91yXzxdiZE2KRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLv8OCqv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72FE606A336
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 09:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLv8OCqv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FDE71F000DA;
	Wed, 23 Dec 2026 09:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017679;
	bh=YcHqxaN8Qk/VltAwrRPjNEtOJwGvBuw+tFcS0o/jUKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bLv8OCqvkDtAsMZi8phFo0rXw3HBW2/aqkqWpD+bgnFGiAxRhm9wrYQCXBOA5AmlR
	 wHewUeRJxgyDhZUztvhYyv5nh1dL064ZsfXq1HJ9s6ClEY0U9tQfwCUPDByNSiJ4VA
	 hVbXVUYPuJhtbGg4MJkJ70MAGztojXE7d8geu371q6cyJ+P8TBSWJdLs4uAtnpPvdT
	 YO4i1x6iSvKexVtUqdkvZgJAyl4hc4n35Jg3Q26hKcodxi30lqRzHx7IAiWK9etYPQ
	 o0WTnQGdN4F59SpLpnONdIsCrCTyc0Hg5jr9tESIlkiBJ8Wtyt41WjJtZ0VGmgRXhs
	 crNpw0HwZeZWg==
Message-ID: <sashiko-outbox-285862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 2/5] docs: checksum-offloads: describe
 inet_proto_csum_replace*() behaviour
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261222092050.523576-3-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261222092050.523576-3-lvjunyu@cmss.chinamobile.com>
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
Date: Wed, 23 Dec 2026 09:21:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: inet_proto_csum_replace*() doc omits chained-call
  zero-fold bug
- [Low] docs: checksum-offloads misstates zero-field meaning for
  non-nocheck protocols
--

commit e8c4e21dc62b624bb3f0b8bfca7f74844bed3e92
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour

This commit documents how inet_proto_csum_replace*() updates complete
checksums outside the CHECKSUM_PARTIAL offload target and describes the
zero-checksum handling expected from helpers and UDP callers.

> diff --git a/Documentation/networking/checksum-offloads.rst b/Documentati=
on/networking/checksum-offloads.rst
> index d4ded890011b2..96e5580d3c2c4 100644
> --- a/Documentation/networking/checksum-offloads.rst
> +++ b/Documentation/networking/checksum-offloads.rst
> @@ -116,6 +116,27 @@ This does mean that the 'middle' header will get sum=
med multiple times, but
>  there doesn't seem to be a way to avoid that without incurring bigger co=
sts
>  (e.g. in SKB bloat).
> =20
> +LCO and checksum rewriting helpers
> +----------------------------------

[ ... ]

> +outer UDP header as before.  When the updated field is neither, it holds=
 a
> +complete checksum (the LCO state of a locally generated encapsulated
> +packet, a fraglist GRO aggregation, or a transport header embedded in an
> +ICMP error) and is updated in place with the complete-checksum formula.
> +A zero field outside the offload target stays zero: under
> +CHECKSUM_PARTIAL it means the checksum is disabled (a nocheck tunnel,
> +e.g. GENEVE by default).

[Severity: Low]
Does a zero field outside the offload target always mean the checksum is
disabled under CHECKSUM_PARTIAL?

GRE LCO (via gre_build_header()) and ICMP-embedded TCP headers have no
nocheck mode and can carry a valid zero checksum.  As the comment in
inet_proto_csum_replace4() notes, those are indistinguishable from a
disabled tunnel checksum and are silently left un-updated too.

> +
> +This only holds under CHECKSUM_PARTIAL.  For the other ip_summed values
> +the helpers still rewrite a zero field, so callers rewriting a UDP field
> +keep their own zero check, and they must not turn a zero result into
> +CSUM_MANGLED_0 when the field was zero before the update.

[Severity: Low]
Should this also warn about chaining multiple inet_proto_csum_replace*()
calls on the same complete checksum under CHECKSUM_PARTIAL?

In net/core/utils.c, the helpers skip the update whenever *sum is zero and
do not mangle a zero result to CSUM_MANGLED_0.  When a caller like
__udp_manip_pkt() chains nf_csum_update() and inet_proto_csum_replace2(),
the first call can fold a nonzero checksum to zero.

The second call then mistakes that intermediate zero for a disabled nocheck
checksum and silently drops the port update, corrupting the packet checksum.
Callers either need to mangle zero to CSUM_MANGLED_0 after each call or
combine deltas into a single inet_proto_csum_replace_by_diff() call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222092050.5235=
76-1-lvjunyu@cmss.chinamobile.com?part=3D2
