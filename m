Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520988;
	b=c9c/xLB/5nbwlZ0SRSabNkaRhxJtXqHWd8pAlMIQXOXQrPLaH1ENlE6VVvl4dLJTOG7U
	 +hVr2WhkMagPQZ3f78PmHjF7MyFvNBzy4d5EV/5zi0q1MpM9J8e2l+/d4LRwfhhFBSpXm
	 ziuUXyO7gtdOSrSKqy2niVLURKA/xvHJea4oyzm6cgY1FzQ5+s1/ZKjltEzKGNSk7/bre
	 CVfbqNb6/OCs60GOPW2sgT3RxbSFSlOJBuSZ4DbiZxfd8pK652a/qb6ujIPwqxqKlr7R3
	 JBcB9mRAlmSJqYpNDpscDvKjYdzeTaVDXB8JvXI4EsjcgsXIsuCVLoVg80dPRUTDJkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jB6jNox3MXFImt8foQZLpngwJFw48bRP3kuSviTRzzc=;
	b=nyb/RIRoZE5WU2+MUMWlgTU4KNj2PH/MnfZAoXT0ra+1fSW2Rgxu9TSWWY69uTzRSpfp
	 QDPjWf/+3FdtCnKKxTgXD7RxGaGx4Sw8MpIwxarIqd2pedQWECCHpPq2Y8vtGw18PjnqP
	 JqPrIWsIK60bM9mm5dDGQsMEwRP7+MWxHoBSnvSyhBxGIIjECF3PC8uUQ3+XlDV3CSM60
	 tkv2j5I1JDPEBBg7No2Yy6SRO1cVWckE99toxWCzKTcWca4DYl34eczsIIzuio/XmM4/6
	 RP/LhDPye90YRHeJnDudd74N+1sM/jijaf+9sE/cgAlc/HF+TlLdinfNhCh3N5FMfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9OFyuMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188FF606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9OFyuMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED9F1F000DA;
	Thu, 17 Dec 2026 15:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520987;
	bh=jB6jNox3MXFImt8foQZLpngwJFw48bRP3kuSviTRzzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g9OFyuMyGJ7oOwpm5EGkYGm6UuRvL6t+DlyuxGfPOrGzG0QkcMTqQx3J7eX4KmEMz
	 +0igvZVJVFvmKoHGgYkpfJ5VFx1lb+YZqXl+Y3aQhOHtOLMLeS/1wneE+c+vKAK8Ed
	 BFGI5D7Qjq1hGpFYJe8iMaohFcapeCBm3s9PBFuaUjMkuaoj595bB1xr2q4f87zEgV
	 DiEXKr1rESmoPeIhC9Ow33pyVJWCq2jjFIBxAM2XVizJdCOGCs+d49OWTHNkwg23xw
	 CkhcJYyHScr5ZvIH+HrFacgx3DdmRng2IkPBsNsJZdFee/WFEP6iH+4+NcxxCjNZZ0
	 +8vTD1KruxBzg==
Message-ID: <sashiko-outbox-275560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 5/8] samples/bpf: drop the tracex4 sample
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?= <alexis.lothore@bootlin.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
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
Date: Thu, 17 Dec 2026 15:23:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] samples/bpf: commit message misstates tracex4 hashmap key as
  caller IP
--

commit da3253e4ed9ea6e5640b06a4ba235b8708a78665
Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com>

samples/bpf: drop the tracex4 sample

This commit removes the tracex4 BPF sample along with its Makefile and
.gitignore entries.

> The tracex4 sample hooks bpf programs on allocation/free functions and
> collect statistics in a hashmap keyed by the calling function IP.

[Severity: Low]
Is this description of my_map accurate?

In samples/bpf/tracex4.bpf.c, bpf_prog2() keys my_map by the allocated
object pointer and stores the timestamp and caller IP in struct pair as
the value, while bpf_prog1() deletes entries by the freed pointer.

In tracex4_user.c, print_old_objects() prints live objects older than one
second rather than aggregating per-IP statistics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drop_kprob=
e_samples-v1-0-561ac9b1a3b9@bootlin.com?part=3D5
