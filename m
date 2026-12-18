Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587080;
	b=ajKvrHB8WsFoXrhMbsSTV275QUJoDNGAdW8Tw/xUjoIyxYtt8A9JmG7EQZDoHSmQRmV9
	 D4bQH1B1WhCrxZpsnoj7OQMNwv1ZJji+4lSYibKxXFo+TnQU+f8xi/okt2w6MXGwCzjtG
	 gRqYt1VSTjzMI4kNYAdutTbeDrltm8PShka7ZlKuGwUHNv9AJ2fNqjIOkCoB0d35FgXiX
	 jdeWL2Oao0jKiHND7+0+dsgGNdLXFpc2YGnAgn7azfuKN9IOl66/EToiWequ0H3kyllub
	 aCuUYsmYBOkhw/4emgsPcyItxK0FssDZZqk8sfwcp3FL9HCniCOjy7gDMSYz4VC5Eag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587080;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jzmdLXn483x+LthIHdM7CnUJYzLI79MW0GpCyzE/pUQ=;
	b=IqIulQXJciAfLO3fNBpK1O1V7A3jy5ZQDX0zjW7PPSB/3deiZuWZDU0pHRO3SBan1yHi
	 Nuyo96qaynIbX6J1NKrG+/bM1dPLJJqc6BRyzhjsy3X4iI+vWGP2omvBGDJdTEF6klaF5
	 CNpXtoBLHBj9z2KyeTPwP9j4yZq5o3Bv02Vcasz+lh9+bN9Y+mPs76AUnZSRKgyybqcSY
	 8cxgGO/HTV49b8Ums5Ksr2xlU7ySaG2iVpFfuiwPDp6acWn0EmAxLTtynZbr1avRb1XIB
	 4etDrxHcIBnlk21fYYOSydw4BE95iALRcN1Ka4QVwafFyttbXgDaUGzwmacLK00E9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OtGrie4L;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650DE606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OtGrie4L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797587076; x=1797846276;
	bh=jzmdLXn483x+LthIHdM7CnUJYzLI79MW0GpCyzE/pUQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OtGrie4Lpy/T71g9+98oYHL5P2huSl4S4i9lUcSvgRO1+SSOxSklT917nXBOZluPA
	 faYbB3+012OhL7wcFke9t0jk8mwRp5uZwh8bEiVioRlSsq7gQdKSNa0vPrd0aKHjp/
	 I2Gxd/LgOkQd1dwlP5bCJQnZFV9DuQ1nXjLIUcAXFSg/Y/Qg5+P3kaeq58VZQIDXTT
	 1pTK6H2C0sOzt+CpCJi+znSjxWv/Y0JZ36nHpvUZ7zq1VhFnhah5mK5zTTJu3UqtLk
	 g3jDoW4q+tuIP2Ll6pMki55lsMymuc6TCb33eC1moHbc7vTOcecxWQVU/kR+YJqSBm
	 rrS+jYX0khqfw==
Date: Fri, 18 Dec 2026 09:44:33 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [RFC PATCH bpf-next 1/4] bpf: Normalize signed probe loads in xlated dumps
Message-ID: <20261218094419.1352408-2-vldsampaio@pm.me>
In-Reply-To: <20261218094419.1352408-1-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: a46540e4b2ac9890a01da11068be4c62a1e779e9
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

The verifier rewrites signed loads to BPF_PROBE_MEMSX or
BPF_PROBE_MEM32SX for probe and arena accesses. These internal modes
reach userspace through BPF_OBJ_GET_INFO_BY_FD, but the disassembler
does not recognize them.

Convert both modes back to BPF_MEMSX in bpf_insn_prepare_dump(), just as
it already converts unsigned probe loads to BPF_MEM.

Fixes: 1f9a1ea821ff ("bpf: Support new sign-extension load insns")
Fixes: a91ae3c89311 ("bpf, x86: Add support for signed arena loads")

Co-developed-by: Yazhou Tang <tangyazhou518@outlook.com>
Signed-off-by: Yazhou Tang <tangyazhou518@outlook.com>
Co-developed-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Vinicius Sampaio <vldsampaio@pm.me>
---
 kernel/bpf/syscall.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..ef57a85caf36 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5400,6 +5400,13 @@ static struct bpf_insn *bpf_insn_prepare_dump(const =
struct bpf_prog *prog,
 =09=09=09continue;
 =09=09}
=20
+=09=09if (BPF_CLASS(code) =3D=3D BPF_LDX &&
+=09=09    (BPF_MODE(code) =3D=3D BPF_PROBE_MEMSX ||
+=09=09     BPF_MODE(code) =3D=3D BPF_PROBE_MEM32SX)) {
+=09=09=09insns[i].code =3D BPF_LDX | BPF_SIZE(code) | BPF_MEMSX;
+=09=09=09continue;
+=09=09}
+
 =09=09if (code !=3D (BPF_LD | BPF_IMM | BPF_DW))
 =09=09=09continue;
=20
--=20
2.56.1


