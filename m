Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738862;
	b=3P+/N7ftzy31A94V6a4WxJO2X8YAQ3gDGoRTNUOShkSrVK18lLw3Im51XEd6+6RjFSIT
	 XOe8Z1McaWz72nllCeExFgUFHVcUhRfesmJZZ42tUa65EAw0F3eqI0iSAMjRAFrdNX6Db
	 pTq+HAL9Zcxr6BEDtN+pbOFPcy40iSsvcTCCxRlyO2G3pLvY0nkZp/Pbku7P9zBCHGowe
	 uw1QNVPXkfzThQHfKqlBwpHq3ODuJp8JAA7RQPIszFLp2NbLfOz1Tz/BsrGHSvXCZ4Uz3
	 /gqoS0HBmy57QBMc/DsiE/bv+HqVlVO62++NaIsAO8Kc6oUHaaGE/Hy5/M1oH0LvFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6xxh2WhVUgvET/qpGod0sfORlvjkjcupPIq2R6qDipU=;
	b=zKUp9Fm3lBoMQazd33SR066D+ithLXtk/XSzAsc210TeNESY7t0Tox9PECIXHhR/+y7x
	 hoJ3x1VxnI1j47CIBWyn52bR/pkV4N+vx+Q3usQJxeOZ/d/8Zomd77CdBHFsNbwZyQDjb
	 4fqWoNZwF+ng58Xc5L2CD2bfxMWCLQmuSqH3dp9Cct4FKM1mUT6ojiao1ppAQkMcXl1Zv
	 Tk1ILGeDYOnJklVRwpInRCdVq6fLRSGZg7wxZPMvaW+dIaIWPe8XIrGIoZHBDhKm7rcab
	 n3pLwojK9AxT6IO5I3lNRaklP1PAWYth0oKYQI9mBf8Mp7m5wI1DBTVjUYVwqx03iLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Soc5fj1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9DA60A2617
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Soc5fj1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D061F00A06;
	Tue,  8 Dec 2026 14:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738862;
	bh=6xxh2WhVUgvET/qpGod0sfORlvjkjcupPIq2R6qDipU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Soc5fj1hDOeFJTFimVmia7/aJD/d1+nHFCNTGxdDDP3Jj8HVuyvfdnxF7R0G9bZc1
	 M7++UPg2N3fMoqiHdUDLS0DhUNj0qujKebLX8o817AhJaeAMUXRRq3AT9iSguFNXx/
	 PWvqjblrg2MiSP59x4Xn7G7rBYyLfAkpkEgrzBFPgyfBeb2DhuJikYm4baIq26fAXz
	 6u2LoLbQo+iYOtqv33a7sjALhzPWQcpld9HxkW+N1QdW9YcKCtB/s6pT0U5QBwmyDS
	 eSyhNE4hYVbilpIwyYXiFwRtZ5wocKq7pqcIQUW8VB4wne7jeZtzCV6JFs2yT8nmIV
	 ItcT7Jm5pN77Q==
Message-ID: <sashiko-outbox-256707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 5/6] selftests/bpf: Explicitly disable token
 in token/obj_priv_freplace_prog_fail test
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-5-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
 <20261208-bpf-relax-get-next-id-v6-5-e021465980af@toke.dk>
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
Date: Tue, 08 Dec 2026 14:07:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: commit message misstates libbpf token loading
  lifecycle
--

commit 43ea467bd44d2173a17fd257e50915410dce2db5
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

selftests/bpf: Explicitly disable token in token/obj_priv_freplace_prog_fai=
l test

This commit updates the userns freplace selftests to explicitly disable
the BPF token with an empty bpf_token_path in the negative test, and
removes the redundant bpf_object__prepare() call from the positive test.

> Now that we changed the behaviour of libbpf to automatically load the
> token fd on object creation, we can no longer rely on the absence of
> bpf_object__prepare() preventing the token from being present.

[Severity: Low]
Does this description match what libbpf actually does?

bpf_object_open() only copies token_path into obj->token_path and does
not create a token fd.  Instead, commit "libbpf: Call
bpf_object_prepare_token() when setting attach target" prepares the token
fd in bpf_program__set_attach_target(), alongside bpf_object_prepare().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-bpf-relax-=
get-next-id-v6-0-e021465980af@toke.dk?part=3D5
