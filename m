Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587074;
	b=DcFtMayZRDzZY3LU+Us/5JCLlMw8dLiLsT0zAu+9gvWb4Eo/DyHkXr81KFGCMeWCjrkk
	 5B0khwmFSiKC479F7wh+JLDlgDzcit3gjPgp/Yu77+put0vma7JRB0q23Oo1Bej//CuIj
	 MT3j2FZyGwnrtZlUl8aiAlcmlvRqzsGl5eoGST1WwsnpsqHLPmL/dJsI1Q2Cpb3msqS5R
	 wXQ2+WPf31a7q4DvE2IhFWGozcPWFGppVJedM30WSlpSpNMxG6kEPebnH8qwbUpEulFvu
	 w3U2nnKSMZ9Mj73jIIgoHrW/g9PPlbpCSry2G6ycv7JxZBaUZ9CG1okL4KdWGASr6DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587074;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yC7lW94xFOgDORw58FRhnzpzUHA9rHB06DvAb1DHU4o=;
	b=SvI/I04MEQFU+h1B4ZN30xu54uY74Dq/zM5tAgnZBcf43GC2hpTZRUn5yCSqDBRk5W0G
	 F/zqHzrC+PlSBNy0wNdg14gJeYmyFi+IaUVF+sfj2awOr1BROtFigChfL8imAeM18e9La
	 9l/Vw8/pXzuStrTiVKF79hbcdOerEYB9FHLZSRH1SmH518FxURDMiwGFbQQmlkBOPplF0
	 Ux9xHRcY/eVnQmkYY98l3FLkEvpcs9uquua3MK6+f6JkeLCJ9JbjMfPp8Dk6pqHqXGfKB
	 c7DO+h4r2zT6WiJ5E2tAJ5M4TGF17MALldF41bSRqx5k2xjSsdUWvxmFmBIb2IxpPgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=qqji05u+;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069E3606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069E3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=qqji05u+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797587071; x=1797846271;
	bh=yC7lW94xFOgDORw58FRhnzpzUHA9rHB06DvAb1DHU4o=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qqji05u+4BCq2HUBGt6iKDLAzGqfczZiES7aprRAUsbVJkIp4OFrk6x98nWwLylrw
	 DkvSPKYx8e7s8Bm6X06AOrK7GfciNFvOizsjk6zesS5W/LuA2ytJfuhlbwqC/mo+6n
	 7WhIzs/u/eBNGpvdr3m+a4e0/cMuFfd+5FfkCTGXEBbniljlrcS4LrnyuDg19w4ziC
	 1z7n8UyUKplcGbbzdwvJDVN4lJbrgGqQhr+t5CGDj7BMyqzJLUS7vTzfhmyZKRnGU3
	 /W+6cUN5eI2+47LvVvzCt0BiWeUOKH2KY04TB2mJREkOPZnQBwfCEWPlFUq0FArXxo
	 2Y2YKj3ErW1UQ==
Date: Fri, 18 Dec 2026 09:44:29 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [RFC PATCH bpf-next 0/4] Normalize probe instructions in xlated dumps
Message-ID: <20261218094419.1352408-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 68cf18fdd589c41d800fb8f9b0c9d80529a3ca0c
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

bpf_insn_prepare_dump() currently converts BPF_PROBE_MEM and
BPF_PROBE_MEM32 instructions back to BPF_MEM before exposing translated
instructions to userspace through BPF_OBJ_GET_INFO_BY_FD.

However, signed probe loads and probe atomics retain their
kernel-internal access modes.

For signed probe loads, this results in malformed disassembly. For
example, the BPF selftests report:

  3: dx_41
  4: dx_49
  5: dx_51

With this series, the same instructions are displayed as:

  3: r1 =3D *(s32 *)(r0 +0)
  4: r2 =3D *(s16 *)(r0 +0)
  5: r3 =3D *(s8 *)(r0 +0)

Patches 1 and 2 address signed probe loads and add regression coverage.

Patches 3 and 4 extend the same normalization to probe atomics.

Commit 1f3cd9719c40 ("bpf: update disasm.c to print BPF_PROBE_ATOMIC as
atomics") explicitly added support for displaying probe atomics with a
"probe " prefix.

I would particularly appreciate feedback on whether translated dumps
should preserve this distinction for debugging purposes, or normalize
probe atomics consistently with other probe memory accesses.

Should signed probe loads instead be handled directly in the
disassembler, following the precedent established for atomics

Vinicius Sampaio (4):
  bpf: Normalize signed probe loads in xlated dumps
  selftests/bpf: Test xlated dumps of signed probe loads
  bpf: Normalize probe atomics in xlated dumps
  selftests/bpf: Test xlated dumps of probe atomics

 kernel/bpf/syscall.c                          | 12 ++++++
 .../selftests/bpf/progs/verifier_ldsx.c       | 39 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_zext.c       | 23 ++++++++++-
 3 files changed, 73 insertions(+), 1 deletion(-)

--=20
2.56.1


