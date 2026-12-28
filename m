Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448499;
	b=Mw4R3WXY8dp+G3Fhl1YddaHHuD0Qd4xGGMl0WdtIzLpa2Kmo46wzLxBrullLk1bf0pSN
	 Eu0iVVa3XlV2HXguoBAzKUVniJ0qQZv7keKOVTt6kG2m3OaKmoEqfklWgTJ8lG9aVk+24
	 p6jFdVpq/WTudAfYonwhrzvW0ea83flTWGxggGuZnwXJuuEq8S7GqJAXa+8Fbzq2rvCSw
	 lLewRIvMp7UBLd6DLLv+lLeobk1sL++3DdZGNPE3+Y68qyQqc2v1XF0jTaZ11cnuHXga8
	 dEPQCcBWLccem7vB8bo2OUu9S09KeWxJZq33ktHMT1tIy/b6BEATk4Nd9IS/3Tx/Z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jr7hxvO8arHZ+THCsQW+d0xJ/bAtthfz7sEZbGAy1oQ=;
	b=ZiqnBLb76lcciXjZNWMMsvsSea/9LHilFzNacR/qlaLf73qogF+QvXJwhjICUImAYjPe
	 CWsD80b0zMcNBf8XWC3NkxlZALZxM1Ciqn8cSDGDvDjeUVW13plgwSOwxcGzht+lJKFF+
	 JPbeqVoR25k90Zydgb8qhkLF7hziUqXrAKHqVwkrOsgvuRPYXnNo19rM5N5ygpTSf1QXD
	 BpfVGQJ6dyzmnSM0N23FCBxQL6ym+BmsaG/EgQRtzfZQgSbwn5LtW3Ij+IrFcR6k/hE38
	 HZsJ78lRN2Yf/gucKXdWgIWlRdILlJZm5YC9MhWXTBQXAmyv5p7tncMZiJaPrWDp/1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1kIu2vS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1A5606A31F;
	Mon, 28 Dec 2026 09:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1kIu2vS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14611F000DA;
	Mon, 28 Dec 2026 09:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448499;
	bh=jr7hxvO8arHZ+THCsQW+d0xJ/bAtthfz7sEZbGAy1oQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q1kIu2vSt0jTQb8fia5KzlA43MKUh1HZbLX2hgEfn0Q0XFBxba16bmVbt8xK9dWsk
	 STcPkZozIu/h35gNknbl1UN7dUoPdK9KsZ3u2cd1a05PxfYcA01X95+KcxtniN5oVm
	 57fzRF2Ar5gqWM8djvdhH07KxAxrW5IqayoCXq+yR6h92L/HKrIJj1Rv3pNNtX/7wQ
	 SymPRA2TZr6LCFslZBRFRVtPOyB04aHaZYi6K+rSkc+pPWDdQ18nn8FPvFvhmzlpWW
	 KT6f1ljHsH6B6ccojrKHwi8VPuduvkPvGs2OO5CT9rzxNRNyf5VNLZbrKAwaMm3sJI
	 1Ksqu8lkJpU1g==
Message-ID: <sashiko-outbox-290175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] ima: measure BPF program load attempts as critical
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henry Qiu" <linux@cbcicada.com>
Cc: linux-security-module@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261228084816.60894-1-linux@cbcicada.com>
References: <20261228084816.60894-1-linux@cbcicada.com>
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
Date: Mon, 28 Dec 2026 09:01:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ima: undeclared BPF_SIG_KEYRING_BPF breaks build in
  ima_bpf_keyring_name()
- [High] ima: unbounded ima_measurements growth via unprivileged
  BPF_PROG_LOAD
- [Medium] ima: silent measurement and audit skip on error in
  ima_bpf_prog_load()
- [Medium] ima: missing BPF policy pre-check in ima_bpf_prog_load()
--

commit 56634cf32fa4fde89a83a3daae762baa4a3dc9fe
Author: Henry Qiu <linux@cbcicada.com>

ima: measure BPF program load attempts as critical data

This commit registers an IMA LSM hook on security_bpf_prog_load() to hash
an FD-normalized copy of the BPF instructions and record the digest and
signature verdict via ima_measure_critical_data().

Link: https://lpc.events/event/20/contributions/2591/

> diff --git a/security/integrity/ima/ima_bpf.c b/security/integrity/ima/im=
a_bpf.c
> new file mode 100644
> index 0000000000000..836b7ee4b0a0d
> --- /dev/null
> +++ b/security/integrity/ima/ima_bpf.c
> @@ -0,0 +1,141 @@

[ ... ]

> +static const char *ima_bpf_keyring_name(enum bpf_sig_keyring keyring)
> +{
> +	switch (keyring) {
> +	case BPF_SIG_KEYRING_BUILTIN:
> +		return "builtin";
> +	case BPF_SIG_KEYRING_SECONDARY:
> +		return "secondary";
> +	case BPF_SIG_KEYRING_PLATFORM:
> +		return "platform";
> +	case BPF_SIG_KEYRING_BPF:
> +		return "bpf";
> +	case BPF_SIG_KEYRING_USER:
> +		return "user";
> +	default:
> +		return "unknown";
> +	}
> +}

[Severity: High]
Where is BPF_SIG_KEYRING_BPF defined?

enum bpf_sig_keyring in include/linux/bpf.h only defines NONE, BUILTIN,
SECONDARY, PLATFORM, and USER, and bpf_classify_keyring() in
kernel/bpf/verifier.c has no .bpf keyring classification.  This breaks
compilation whenever CONFIG_IMA and CONFIG_BPF_SYSCALL are both enabled,
and the commit message example showing keyring=3Dbpf also does not match the
tree.

[ ... ]

> +	/* IMA initializes hashing before activating its policy. */
> +	if (!ima_policy_flag)
> +		return 0;

[Severity: Medium]
Should ima_bpf_prog_load() check whether the active IMA policy actually
measures bpf events before duplicating and hashing the program?

ima_policy_flag is non-zero whenever any IMA rule is loaded, including
default UEFI Secure Boot sb_arch_rules[] that do not measure label=3Dbpf.
Every BPF_PROG_LOAD then allocates and hashes up to 8 MiB of instructions
before process_buffer_measurement() calls ima_get_action() and discards
the work with -ENOENT.

Checking !(ima_policy_flag & IMA_MEASURE) and querying ima_get_action()
for CRITICAL_DATA with label "bpf" first would avoid this overhead.

> +	copy =3D ima_bpf_normalized_copy(prog);
> +	if (!copy)
> +		return 0;
> +
> +	hash_hdr->algo =3D ima_hash_algo;
> +	rc =3D ima_calc_buffer_hash(copy, bpf_prog_insn_size(prog), hash_hdr);
> +	kvfree(copy);
> +	/* On a hash error, skip measurement without denying the load. */
> +	if (rc)
> +		return 0;

[Severity: Medium]
Should allocation, hashing, or seq_buf overflow failures emit an
AUDIT_INTEGRITY_PCR record instead of silently returning 0?

Existing IMA paths such as process_buffer_measurement() and
ima_measure_policy() log AUDIT_INTEGRITY_PCR on ENOMEM or hash errors and
use GFP_KERNEL rather than GFP_KERNEL_ACCOUNT.  Because
ima_bpf_normalized_copy() charges the full copy to the caller's memcg, a
caller near its cgroup memory limit (for instance with a delegated
bpf_token) can force kvmemdup() to fail while letting the BPF load proceed
with neither a measurement nor an audit failure record.

[ ... ]

> +	ima_measure_critical_data("bpf", "bpf_load", data.buffer,
> +				  seq_buf_used(&data), false, NULL, 0);
> +	return 0;
> +}

[Severity: High]
Can an unprivileged caller exhaust host memory and stall TPM extensions by
repeatedly triggering this measurement?

Unlike existing ima_measure_critical_data() callers, which are restricted
to initial-namespace privileged operations or boot, security_bpf_prog_load()
is reachable from an unprivileged user namespace with a delegated bpf_token
(or any unprivileged user when kernel.unprivileged_bpf_disabled is 0) and
runs in bpf_check() before instruction verification.

Under ima_policy=3Dcritical_data or a label=3Dbpf rule without a uid filter,
looping on trivially invalid 1-instruction programs with distinct
immediates consumes no BPF FDs or cgroup memory, yet appends permanent
memcg-unaccounted entries to ima_measurements and runs synchronous
tpm_pcr_extend() calls under ima_extend_list_mutex until host OOM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228084816.6089=
4-1-linux@cbcicada.com?part=3D1
