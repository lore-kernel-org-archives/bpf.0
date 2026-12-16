Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797381267;
	b=gqjC17p54ih+oi6J3QuVZ5AVShu9VEfSqeiLWh9+ZdCaTya3TEH14P4OIIPJbL1z25mN
	 h2PVSjAgn6uJMa+510p/V1XA7xe/5uW+pcA1veHOYhlFiGUKTwSr/W+p/xcS37fddgjst
	 WCARMUyy1H8zjQbKjjI7N9q3ZsGsp1VpJJpFBRK4SZ22D4VB6ENsWOkDombPVIQEyZtit
	 1m0lOpvF/OSWRxeciwumlybCNIoe9hr8d6XFMU4api8MoMvtuqC1o9uehf06Gl4p/+S8q
	 MaGsb1ASQUXYJUvM/LA7ljWTKZ/gupwidiALexp09wB8g4FC8P9W6nJ1Ul0/oSFbLgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381267;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XeIuqW2K/FfIZrzjzQ4T20yqm43glULkfffczZH2QOY=;
	b=FtPSnqlJFrANm+Ywgr7wSEM2f9V5CwH4GYVvmMqppA65yWDueBUjtmXOaozw1Fg3F3mJ
	 C5VknA1aN07fgS/sxb9Cuw9SFwULzVR23it+F63k4keViROyd2QvXIwOjQynlY3/1+ACE
	 Hxey9WPm9xwdhfO6jUyiqcgbA1S4n6VRcsAL/rKCrS2Lm+kmsCKS9gsxtmSbhjqixK+9A
	 R5LMcczz4tHHLByT4nZ05LIkCRFQ4b7l5s5bigLNj2GVJpLW+PqkadyanWuCsRBYpAqP3
	 iSEZCeIIC7nXyif9vN1GRKO9NDxp8JcmrloOKVSX0RldEI7/5Lcf3Wp3SEean0WUIig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll9ezgDV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA95606A31D;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll9ezgDV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797381267;
	b=Ci8SXGhRQmpyMAD7XyA8BycwZpQb/L5k8i8sHmYE4J/wepJMaJXKk1tKEikJXsMZDKnI
	 lNDiqzYldZiaBUzBMAWDEVrdsGYcvfcVKmBtRjGEA0ML4HBtTUHLrTb2SV/QWQBU5A9oF
	 OyPRRibU5TBT0Aihy+TLlZ9laMP7/mI5U+L0Q9Ukl6SQVdaDva2Y98P/GRlUCGxWK/ccx
	 0VzK0s2ez2XuvGZ+cbKDjaqMU3jC9ttWnfO3uw5IBeYYZ6Ff82sE1kG2GLDnnyBk8NDhQ
	 95dwoSU7uoYv3aupeD4+nL9JhGboj57Kpvj6IsOKKwqUExdX8FiEWRjmnfxzA3iRRLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797381267;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XeIuqW2K/FfIZrzjzQ4T20yqm43glULkfffczZH2QOY=;
	b=vNJYq/12KhjoGSkt8c+DDsv6kW5cx3NCHkFOJVEQhP/jnmZR5qxvI8A258+xedKfldRz
	 HxBh6uLyy5mDsnEhw4Hk6N8DB8fdr2auWSDpny9sQ9G6MkX07nQyaloBWSpBzEOiP8KUx
	 sEhuNnoB1cm75hWZh1KKR3JYO84Z4WzndgRJ15OXmkC5MERyJmRs8vD/xyuayTORky5PZ
	 V4JilvYzCfvQLKmbEvlI43uL/9OBdswCI7BEQZMbbTbWwniv0GocK7VEi/7iultTkoJ3E
	 JUMStBZIkwWlyXX1lq9tWKt3RBIZ65ql0dYT2mnTXtXY/S5HvwaFy7fNHog5S9SXItw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 310B11F00936;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381267;
	bh=XeIuqW2K/FfIZrzjzQ4T20yqm43glULkfffczZH2QOY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ll9ezgDVcTnxrgDtzCpQJJNs3FiXCMYuVR93HP5ECly5klRBv2bDcV9fyqUV+6tje
	 7owG7Z5Ca0wVrLqCM+KgdCQ1Wp2qIzoZccAsM4/JJbq1W0MDU0gNC6RHHXcosoRcls
	 pwoZcuEQK8H5tVkcEhSz+CvdRfuGqsMOsilpnpuiT4Y4FRckdrfZ0NpGkUYluKfQFf
	 BQ2zpHSnIYpWOdjG6R4+pdmb0xndEw/IAX5VHBAev3Xv7eRpDI/gfp9GRPxS6vLOnC
	 6ypefzXgevd67ASQqYQeJjC8OVsGl9YG9aIyHcEjabt8QZPC7EtgNFuBcU9ycZW7iJ
	 C2pWN2BqBfBVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83FD454405;
	Wed, 16 Dec 2026 00:34:26 +0000 (UTC)
From: John Earle via B4 Relay <devnull+John.Earle.Blackchamber.io@kernel.org>
Subject: [PATCH bpf 0/3] libbpf: Fix btf__relocate() on non-split BTF and
 split base BTF
Date: Tue, 15 Dec 2026 19:34:17 -0500
Message-Id: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIncIWsC/yWMQQ6CMBBFr0JmbaM0IsWrEBdtncoYLM1MNSaEu
 9vi8r+891cQZEKBa7MC44eEllhGe2jATzY+UNG9bNAnfWl12ymXg2KcF28zKkkzZeWsoDIm6L4
 fTHceHJQ6MQb67s8juBTg9ofydk/0uX5WbW8d2+iniop4fFnJyLBtP4ku0MydAAAA
X-Change-ID: 20261215-btf-relocate-split-base-88f27798549b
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797381266; l=2013;
 i=John.Earle@Blackchamber.io; s=20261216; h=from:subject:message-id;
 bh=cIj1Qyjg24lWoJn8EFFduDQeoeFbeEBcnzFHp/FNqwY=;
 b=6ZDl/VmJ97TBccQEwoX0VHlWHVtdr1Zn+ub7ZYhDVKaM/1fN8aO9ip9XlQ7blNDY5rCj+yAHt
 A9uaGVCg713BePhXQZzLyJWiB8oLmiY0AFNcTM/5AkjdXLaBmLrI5ih
X-Developer-Key: i=John.Earle@Blackchamber.io; a=ed25519;
 pk=8/3O4pRk65ivk41y2BSa1u9/x8MvMcsIZaktS2alN9c=
X-Endpoint-Received: by B4 Relay for John.Earle@Blackchamber.io/20261216
 with auth_id=1894
X-Original-From: John Earle <John.Earle@Blackchamber.io>
Reply-To: John.Earle@Blackchamber.io

btf__relocate() trusts two assumptions it never checks:

- btf is split BTF. On non-split BTF, the distilled base is NULL and
  btf__type_cnt(NULL) dereferences it (patch 1).
- base_btf is not split. On split base BTF, base_name_cnt[] is indexed
  past its end with base name offsets, and split string offsets are
  rewritten without the base's start_str_off (patch 2).

The second one is reachable from bpftool's documented multi-split option
with genuine kernel BTF. On a 5.15 kernel, br_netfilter's BTF was
distilled with btf__distill_base() and wrapped in an object with .BTF and
.BTF.base sections. Then this command crashes in 5 of 5 runs:

  bpftool -B /sys/kernel/btf/vmlinux -B /sys/kernel/btf/bridge \
          btf dump file br_netfilter_distilled.o

It also crashes with btrfs, drm, ib_core or dummy as the second base.
With the counter array made large enough to avoid the crash, the relocated
types get wrong names. So relocation against split base BTF never worked,
and both patches return -EINVAL.

The kernel's own use (module BTF against vmlinux BTF) hits neither case.

Patch 3 adds a btf_distill subtest for each case. Each fails under ASAN
without its fix (SEGV at btf_relocate.c:458; heap-buffer-overflow at
btf_relocate.c:234), and with the series all 11 btf_distill subtests
pass.

Tested on libbpf v1.9 (cd87fc1534600d92aaaad4b8bc086d0b3b2da4f5) with
bpftool v7.9.0.

---
John Earle (3):
      libbpf: Reject non-split BTF in btf__relocate()
      libbpf: Reject split base BTF in btf__relocate()
      selftests/bpf: Test btf__relocate() with non-split BTF and split base

 tools/lib/bpf/btf_relocate.c                       | 11 +++-
 .../testing/selftests/bpf/prog_tests/btf_distill.c | 74 ++++++++++++++++++++++
 2 files changed, 84 insertions(+), 1 deletion(-)
---
base-commit: cbea40d5e08a7bd64f5527af71782f965f4f40b2
change-id: 20261215-btf-relocate-split-base-88f27798549b

Best regards,
--  
John Earle <John.Earle@Blackchamber.io>


