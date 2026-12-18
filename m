Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587087;
	b=Bs6/fLfaZQvnGjWjvGU8T4/YIdO2eGaxIjXnpbiEy5bLqr4vFbNoPDSDg7hUO+XOw2fQ
	 wceDxnthfgzFjoFeN6PGLvellKQ7j9b3DZctYcK1QbF/naDkN2Y0adfpYEUtX+FAO250s
	 a2m0TZWnvVMl1g7MkIOCAndkFN5gesyN/pVG4ag+4jRqOLn2afkHIHh/vH8RcmonQ0dwC
	 jrv++ihb6BDQDaQglfJKShB/I3VcBTMqR0jGP3zL0RM9PempyYR0qBy1PFzr6zR+9STrH
	 DQti8fAqF71H6viybD5I+D53WPPrhs/YTwQIRDMmlwD0v3dzymnMmDFt9/xdaNVJ5nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587087;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZrMNLO97yo7EZcKx0TYiM2mitHBgSMjT3LfVF80hHHs=;
	b=4kXWre+EV61QpwiHXjgXTDCaQ5D8wPEMuHYfGeMGUKXhVrjUzmwonF6ql1SJrzp0fFOW
	 dMvXuAi/RiaIrcE71HJcfA1rkftvd5xNT3YVAvBxVpcVRrKzme8KT5WyWOYs/SfaZfTnK
	 CFSzxZUO/grt/1V5ilJOCKtLaor33Aaa0kz9EmHB8XniHf/HCthCTIecyV8XszGcgqW8C
	 zYGmhrmtzOlrHFdlp2VkwXCsmY2Cz3xXsmjubwYqMM7ArvHKRnoac0qEbMxgQgo+rG0O+
	 FNHYgl8FGPjkuup0fRSJjiGOTkwCnDq7/zgF6dREFha1jj0+18AYTNWVaM85Ow6RYYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=O+uM2fjG;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4F1606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4F1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=O+uM2fjG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797587084; x=1797846284;
	bh=ZrMNLO97yo7EZcKx0TYiM2mitHBgSMjT3LfVF80hHHs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=O+uM2fjGFaFR7WF+BUDqOrgYBHLwgRX7Vm7gOHAqn/WuvbURuSgS+seCGaHl06ppn
	 tsXCthh30kM6Xxu7aAWZqT+WpA4lAk8UrWbwxogqvmvnugk6219Sf9LayQ+yblidO7
	 iBrzwLvDklqbV0j2ge59ph4QtcqizVPODUMo6WOdFhq/7WqlZ0UbifOLU/KiqpDuXQ
	 ATr6RmQjLtt7s+jaGludcjC7BnfXMdRUkNGaY9+gxBXKwGqrRVVPEyaFk1UEsPrDP+
	 P1ZMXb51jIaVTMj+6D7IUXcIWvJu9kuNJs5Wkep19eXHq1xP0lrDuy2kDrMe0y/gGr
	 QTNZiOJb60+Rg==
Date: Fri, 18 Dec 2026 09:44:42 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [RFC PATCH bpf-next 3/4] bpf: Normalize probe atomics in xlated dumps
Message-ID: <20261218094419.1352408-4-vldsampaio@pm.me>
In-Reply-To: <20261218094419.1352408-1-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 2fbd0cf21dcc95480b26568c61e3b1aa36140135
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

bpf_insn_prepare_dump() converts internal probe memory access modes back
to their user-visible counterparts before exposing translated
instructions through BPF_OBJ_GET_INFO_BY_FD.

Arena atomics, however, retain the internal BPF_PROBE_ATOMIC mode and
are displayed with a "probe " prefix.

Convert BPF_PROBE_ATOMIC back to BPF_ATOMIC to make the handling of
arena atomics consistent with other probe memory accesses.

Co-developed-by: Yazhou Tang <tangyazhou518@outlook.com>
Signed-off-by: Yazhou Tang <tangyazhou518@outlook.com>
Co-developed-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Vinicius Sampaio <vldsampaio@pm.me>
---
 kernel/bpf/syscall.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index ef57a85caf36..91873301bc66 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5407,6 +5407,11 @@ static struct bpf_insn *bpf_insn_prepare_dump(const =
struct bpf_prog *prog,
 =09=09=09continue;
 =09=09}
=20
+=09=09if (BPF_CLASS(code) =3D=3D BPF_STX && BPF_MODE(code) =3D=3D BPF_PROB=
E_ATOMIC) {
+=09=09=09insns[i].code =3D BPF_STX | BPF_SIZE(code) | BPF_ATOMIC;
+=09=09=09continue;
+=09=09}
+
 =09=09if (code !=3D (BPF_LD | BPF_IMM | BPF_DW))
 =09=09=09continue;
=20
--=20
2.56.1


