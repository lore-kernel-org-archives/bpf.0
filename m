Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797381268;
	b=s03yvYnVzxeGiRYzyNdg4Czm7ExQ5sf4iSxQ2ixwUpQRVb+IJ1tgDSiFq4NVFj/K2XQa
	 idk3EQYBIgdmFHkX/zGQ4zu0kl28Wa0Eb0alYfCfluPdBXrub1vWy9KvhVdkbi1kswmpE
	 0/ojbshNe2l3456YwfFzOITMtHxXKNjqiuel54DQh0N+C2aqu5tTnRKRYAAaclX8XUqso
	 wI38lBIVoau44HbwNVPLIK63rl4SzgRZigcjn4ipCH7RKkgcYIeat17caDgvSQWorFHw1
	 n6K485PhyVlf2iFKjHH6kwp/leYdZVJQC+TdYIMN83UGy9XikRnxOOhNXLaUQxmTorw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vZo4Zj7WdyzABHpiabVd9OjlAn/zjvyJN7lB0lSMUa0=;
	b=jGOkLsDtikRnGy8X8H/NmmM5L9LPsMlQdm1sNcuQLxPi4QzT0CsOgVSAim3VAXDsKST+
	 LdJtQUA9k//+S6axyo1sI5l7L4V56NbDp3oQwu1itUyIrCJGZEGf4Euh3Y17TIZMykpTc
	 mTM2qrvHQrAR7nRW7Rbj/UghFtRCBHcrjntWT1W/5JNhERNMZRn8GAD5Pn4WJhJozI719
	 Lh+/aZgxHh5NnqeMB969Db48fPC/3O0e+P0kNWI1YXf0GxD+t5B13TXId0Dlc7+B6P6hN
	 ogieBfq894SqtZGA727qUftKRdY+iZ6Q2LMjE/OqQWcK519io5k/TnVurFlTH/fTJ9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m84LKz5h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC453606A332;
	Wed, 16 Dec 2026 00:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m84LKz5h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797381268;
	b=U8kYQ4koOpoB8pU7KP35kSbkUi14C065x0eBStSug1GxK/+R+FFgbmYTdcnKTaE2So2E
	 jZEN96Vb4dHgKDRrKgKCvgFoBP8IHFc4P2j5DfdAocTWCxyNiJDAwq4GdST8St8xCAKIR
	 aBtN6/E3d+jgVkMCPtI5HHDNjQTHasVJ6NNDUmau1Lj1+kS8DdMQnrMtF5F4/OHeGCP1p
	 z+lnNJpsKYB6Hjd/+9/vt5tEXXhuTW3/6wExCA1y/BWdkLhEXP8vGM6lpiAgBJQ4JXRDS
	 jClraVdRG369tT13yAeXQ4QGZZUDc5/Q4Jlwa7u4ABld8mJUWnKQbW0ArUpKcRG8+Og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797381268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vZo4Zj7WdyzABHpiabVd9OjlAn/zjvyJN7lB0lSMUa0=;
	b=NHyorJbN+WE/yfCsQM/78rYli0m6BoN08HK5449mKh9PSf8vztWZVlVal20ytuB7SfoM
	 Lm7p0Lh1hroPwV8RlDiXQityCCYVyw8tZVIomPowHpL3Xk7hZzNlFaBlMXYfognWYySdV
	 0LJlM+iDT55iSEwR1b2faXmVu9/8oWk6mJdeqTaWNBZkWeja2V2g001TSHpH1R13otYOd
	 sSqnRH0T6IYi1PDMIav6oJ03VERaRrz2mKY3vThWVIUitUjjjrBarNn09r6DgAqNe9Eyd
	 ek/IKqSg5FNztKlwhllyxPM+JKdTSnEBUjih75WhZGQrSaW1Ub0SsX50rKj31ycdrEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B19AE1F01565;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381268;
	bh=vZo4Zj7WdyzABHpiabVd9OjlAn/zjvyJN7lB0lSMUa0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m84LKz5hnqCOE8W6Syql0n+kTKujukhBWqAJ0S+h2t4f2TIJz0sWK/kuKCyUd70fj
	 P9DSBUY6ve+PqHMSJuTTLxT3AFgsXuDBUAHSFXWGBb+9JZMRkjv/8hdcH1Im4ZcDWm
	 skXYIF3T2CaN8UwCKeRVmrOOw/bP86olmP0IQQ1m99QfsBe5CExVXiaXboKsnhH3qd
	 ZZkZ8Xt2QZ3E+ABD5Gj431DbXInm+3nVFJJI83VEtfIWI7M7IEt+/EmMiQD//1v+ic
	 YwYKyEMBRZbHSgs0cvwtREXb+G3ov8WHQgE7pbobubMoIQNFFjg0x5JCy/J4cZ8p9E
	 2M/WtuEHLLw8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E20854409;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
From: John Earle via B4 Relay <devnull+John.Earle.Blackchamber.io@kernel.org>
Date: Tue, 15 Dec 2026 19:34:19 -0500
Subject: [PATCH bpf 2/3] libbpf: Reject split base BTF in btf__relocate()
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-btf-relocate-split-base-v1-2-5d742a416c02@Blackchamber.io>
References: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
In-Reply-To: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
To: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Shuah Khan <shuah@kernel.org>
Cc: Alan Maguire <alan.maguire@oracle.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, John Earle <John.Earle@Blackchamber.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797381266; l=2795;
 i=John.Earle@Blackchamber.io; s=20261216; h=from:subject:message-id;
 bh=3gf33oC1nxAEZoRUNKqK5PxZONHe13t94j0shyjnWBE=;
 b=zxyvjc+TB8o2/ybzeZASDQ/qP8Hkf8ud/mVk59KBC3Yvtd5BEzoidDMiUaXwy9MOsGUynwIlG
 RKgt9ghHAlbAhPe3PQ4FbxUPZHr8y7PDMIww0ckVRWEKuUA4WmoNnMW
X-Developer-Key: i=John.Earle@Blackchamber.io; a=ed25519;
 pk=8/3O4pRk65ivk41y2BSa1u9/x8MvMcsIZaktS2alN9c=
X-Endpoint-Received: by B4 Relay for John.Earle@Blackchamber.io/20261216
 with auth_id=1894
X-Original-From: John Earle <John.Earle@Blackchamber.io>
Reply-To: John.Earle@Blackchamber.io
Content-Transfer-Encoding: 7bit

From: John Earle <John.Earle@Blackchamber.io>

btf_relocate() assumes that base_btf's string section starts at offset
0. It sizes base_name_cnt[] by base_btf's own string length and indexes
it with base type name offsets, and it shifts split BTF string offsets
by that same length.

When base_btf is itself split BTF, its name offsets range over
[0, start_str_off + str_len), so base_name_cnt[] is read and
incremented out of bounds, and the rewritten string offsets ignore
start_str_off.

bpftool reaches this through its documented multi-split base option,
with the running kernel's own BTF. Here br_netfilter_distilled.o holds
br_netfilter's BTF from /sys/kernel/btf, distilled with
btf__distill_base():

  $ bpftool -B /sys/kernel/btf/vmlinux -B /sys/kernel/btf/bridge \
        btf dump file br_netfilter_distilled.o
  Segmentation fault

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 1 ... is located 244 bytes to the right of 28951-byte region
      #0 btf_relocate_map_distilled_base btf_relocate.c:234
      #1 btf_relocate btf_relocate.c:490
      #2 btf__relocate btf.c:6653
      #3 btf_parse_elf btf.c:1559
  allocated by: btf_relocate_map_distilled_base btf_relocate.c:225

It crashes with each module BTF used as the second base (bridge, btrfs,
drm, ib_core, dummy). With base_name_cnt[] made large enough, the same
command completes, but the relocated types get wrong names ('',
'ue_offset', 'set' instead of 'br_nf_dev_queue_xmit', ...). Relocation
against split base BTF has therefore never worked, so reject it with
-EINVAL and a warning.

The kernel only relocates module BTF against vmlinux BTF, which is not
split, so it is not affected.

Fixes: 19e00c897d50 ("libbpf: Split BTF relocation")
Signed-off-by: John Earle <John.Earle@Blackchamber.io>
---
 tools/lib/bpf/btf_relocate.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/lib/bpf/btf_relocate.c b/tools/lib/bpf/btf_relocate.c
index 250760b13..b83fb467a 100644
--- a/tools/lib/bpf/btf_relocate.c
+++ b/tools/lib/bpf/btf_relocate.c
@@ -454,6 +454,15 @@ int btf_relocate(struct btf *btf, const struct btf *base_btf, __u32 **id_map,
 	r.dist_base_btf = btf__base_btf(btf);
 	if (!base_btf || !r.dist_base_btf || r.dist_base_btf == base_btf)
 		return -EINVAL;
+	/* Base name offsets index base_name_cnt[], which is sized by base BTF's
+	 * own string section, and split BTF string offsets are shifted by that
+	 * same length. Both assume base BTF's strings start at offset 0, which
+	 * does not hold for split base BTF.
+	 */
+	if (btf__base_btf(base_btf)) {
+		pr_warn("base BTF for relocation must not be split BTF\n");
+		return -EINVAL;
+	}
 
 	r.nr_dist_base_types = btf__type_cnt(r.dist_base_btf);
 	r.nr_base_types = btf__type_cnt(base_btf);

-- 
Git-157)


