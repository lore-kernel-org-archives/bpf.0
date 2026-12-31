Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733489;
	b=MgzBw92y1mjTShsoC62rYPctHVu7/c7xk6YbrEdNl+SgsAd5lV3mK4A1sQvB76utmGP3
	 fPj+qcKMGH5hG3oHrCAH4PmLRPqsZ6PYjkeL4MMwnFKA3G3T3JfPo5YdcAQ5ifI5rb2Jp
	 1Vl+4uMIfYanOwDD74mnHSce7d9MApPNfEjkOWMO+tQUF9y12S2pcrkpGEJgvvQfiY++g
	 e/PpFxBKXt3G+5zkxfzZdEMS6BO6HHAwTS5KDGvAyW9J2Ow1l0iU87ImZLL4L8QeAovzm
	 MUBdSo2dKfqscD+49jrO6kKNhSDyI9AqBabVmzUvy1Trqfqi2ZniQ9SVvay20TEodCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7ioDE8P0n97To1lVzf1GNDgJxcFnT0nN0pOPljZYZnc=;
	b=S4nNszKEx0g+aATzez5QeYOWoC/Ddk5qCY0b3H4f8CuhZ+xFZ9FwdGcSi3T15IgJ7vwv
	 dZhVYIau6YTkkSLOcpeOh+j/K/+IQbYqYetVeYAwVvJuRK+VieNG9CyhOWklZzpKhHm4x
	 lUtM7BJReo1SRKroScRwxoRm8bCZWJD9E/xk8v4lEuDU7oKFUarZwmfqJl6s1ANAx7n/f
	 1NGrEOsKEuqvNkmLHqUHE4/Ro3uEhRE8BD4aOq/U6aHtLSuJvl+zb+Mcg7RWBOhoROvyn
	 udefx1A5nznXErCo3jEb0eR/NqDW/GvC4b2Utmm33BWOUmR6/h00uG5Av1nEreuX68Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihfBe96H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02774606A683
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 16:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihfBe96H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D691F000D0;
	Thu, 31 Dec 2026 16:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733488;
	bh=7ioDE8P0n97To1lVzf1GNDgJxcFnT0nN0pOPljZYZnc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ihfBe96HkhCZ7/FZI94InpssB02l9CKS6OjTNJNlaCPkdrbwWMH8qpjJZ8od0JF8Y
	 ajtHGv6+WuEPT2xOR9YeaP8qQ/lZizi5OPGfqMevrxvKvi/Enk+Pmxb5khcrsJdMc+
	 7A1LGPuO77CSnhf/O0rAHD6Fye2tOg8qptkcbBj0TjHiVanIzdisirVLMU+GzX0J5i
	 ruPVKtfcvU0VrLwJWmidd5Gp/iqZ+27Cgm9S4Cg7oMPO4mrjfeLk32UNPqkfkvesEF
	 aF15PvERkdurD2/HONTzsUW75n+Yodm5CLfV5CALIPaac64PFVNXv9oZjmITX1iT61
	 0l2JO/8dbxrRA==
Message-ID: <sashiko-outbox-294091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Check that the fixed up
 verifier log stays terminated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ananta Srikar Puranam" <anantasrikar@pm.me>, bpf@vger.kernel.org
In-Reply-To: <20261231160020.264536-3-anantasrikar@pm.me>
References: <20261231160020.264536-1-anantasrikar@pm.me>
 <20261231160020.264536-3-anantasrikar@pm.me>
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
Date: Thu, 31 Dec 2026 16:11:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: bad_core_relo() pre-zeroing masks TRUNC_FULL NUL
  check
- [Low] selftests/bpf: ASSERT_OK_PTR(memchr()) relies on stale errno
--

commit e2f0280ae7cef3e3b0965f47a673da43d926f238
Author: Ananta Srikar Puranam <anantasrikar@pm.me>

selftests/bpf: Check that the fixed up verifier log stays terminated

This commit adds a check in bad_core_relo() to verify that the verifier
log buffer contains a terminating zero byte within the size passed to
libbpf.

> diff --git a/tools/testing/selftests/bpf/prog_tests/log_fixup.c b/tools/t=
esting/selftests/bpf/prog_tests/log_fixup.c
> index 57c6751a0e490..cf6d4ea1015ec 100644
> --- a/tools/testing/selftests/bpf/prog_tests/log_fixup.c
> +++ b/tools/testing/selftests/bpf/prog_tests/log_fixup.c
> @@ -30,6 +30,10 @@ static void bad_core_relo(size_t log_buf_size, enum tr=
unc_type trunc_type)
>  	if (!ASSERT_ERR(err, "load_fail"))
>  		goto cleanup;
> =20
> +	/* the rest of log_buf is zeroed, so check the terminator explicitly */
> +	if (!ASSERT_OK_PTR(memchr(log_buf, 0, log_buf_size ?: sizeof(log_buf)),=
 "log_buf_nul"))
> +		goto cleanup;

[Severity: Low]
Can ASSERT_OK_PTR() reliably test the return value of memchr()?

ASSERT_OK_PTR() checks libbpf_get_error(ptr) =3D=3D 0, where
libbpf_get_error(NULL) returns -errno, but memchr() never sets errno on NUL=
L.
A failure therefore reports the stale errno left by test_log_fixup__load(),
and a NULL return would silently pass if errno were ever 0.

Using ASSERT_TRUE(memchr(log_buf, 0, log_buf_size ?: sizeof(log_buf)) !=3D =
NULL,
"log_buf_nul") would test the pointer directly.

[Severity: Low]
Does this check actually cover the full-patch truncation branch in
patch_log()?

On that branch (orig + patch_sz >=3D buf + buf_sz), patch_log() sets rem_sz=
 to
0 and copies only through buf[buf_sz - 2], leaving buf[buf_sz - 1] untouched
unless the explicit terminator write runs.

In bad_core_relo(), memset() pre-zeroes log_buf[239], and for a 240-byte
buffer bpf_verifier_vlog() also writes '\0' there before patch_log() runs.
memchr() therefore still finds that pre-existing '\0', so
bad_core_relo_trunc_full passes even if patch_log() omits termination.

Pre-filling log_buf with a non-zero byte and testing a TRUNC_FULL case whose
unpatched kernel log is shorter than log_buf_size would cover both truncati=
on
branches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231160020.2645=
36-1-anantasrikar@pm.me?part=3D2
