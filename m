Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796787257;
	b=alfrIlz69oR27O5vcoGdDnqttupTpM4upFNCquyUlUOl3opSuATfPM5HiOuZ/xgz261g
	 1AceapAPa9AEl8dC2GkC6Ooh0UwE/ehWCJj3a7pAa7BUMeoducKKbmKpI3Bw8QNoWOcuY
	 87zpKm1kibMO41hVV8y7ZgvdqVsJ8twfHq40OGovfWSBn6cF/ZyJRnaOuLauKzPWiAe06
	 td698RE/Fn+MT0QCbJ2OBDRv/AttxXI6TIjN0UL9OfD5U0WMCU7o8fekCQYGinSBEk/zC
	 sZ1daSMZ/Xm36PlH0y6P3pw5A8BsLMbNjblgXP/IYbEPax8XZ7BJ+Umz0nPsGBRH2xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V2WY6HVwLy/QXRE/01u+vjqshRn5i/WYm2POmuLNlTs=;
	b=VlCW5+QBWV/FuVCJD4BWGj70qsOPA7Bz9DimOAb1ZsQkQXRi1hCkhQXuw9EAkaS/OgQe
	 elrQ1Gx+nfz29wOp4sIQTQfL+vySFrO4v4JIIdb7L8JuLEW+v9qQMkniLDutgcvP1vEeo
	 yy1SDZWdHERxpTXF4sUPIT/eIX5iFI0k3QcybVtNUqMgXUFhOF1WnNfbD4APT6eFBoYIU
	 tS+wkUjOmiJOEudE8kfCr9UniVVZOVm/vR9X9N5pmGaEL3DaM+fs+F8+RskMRgVxXIXre
	 PfU4RXG8/VOJQ7eQBS0mQSq9qZovzF/cfIDbFMyAOr3bmCjJVjxp/2p+ciKpAjOSFCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1WG6Q4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1E9606A31D;
	Wed,  9 Dec 2026 03:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1WG6Q4+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796787256;
	b=JnnFJeVp+NdMwiSLFB/yFqMZPlyG/x5wQoQ/nKTfR4Wv4MW8zV2eb8cbU2qTcocw+7t+
	 5DhVkpLSEubN7m0W6aY47zDj7a0AQUInGtx2KM6Id8cCpCII7inIViH3D+wyZk/lZePAz
	 VcoPx5E60CurSYooaZs7sn7Am+Ofa/WQGH2bQ9AiEpxU1vqx8/Nd5nhUTNwQyi7RQP/iW
	 +rGbf89ShGr+XF/oSD+TtEInFppJFn5il8wtZc4BnBSnlH5PrZQpKqMnOUp/2hwjT8mho
	 o0xXQtMnyewemfskM+j2k/P3iSzWX8ZejVLMOfB3gQVyBqYs8RDTP/zGfDvzP5/M9Hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796787256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V2WY6HVwLy/QXRE/01u+vjqshRn5i/WYm2POmuLNlTs=;
	b=et6mr9Bi97rq85aAe50tCV6UH0KHdbPQPGKjJcL1+/iF/yUHUH8ZYu7Q6D0gCUwz/JaD
	 sZabHix2/43nhwSgWW/jH8JN0FuIw9rwVLPcAtzcUGlBVr7s20CYz3elzJsH+4ILPPo2u
	 DQSnA8vFtnq4UHrCoA67SUQQS3qgqj85ehaJq3Qkc1ox0Z9pnDLnipXnXAv2prqHPe7n/
	 jPzAgzI8r+ZFjo5aVVSizWMglCxaRm69HIxLx+w+l3LH5x+hPJWdzPDzApBt05FTTbEYV
	 KXM+br/BBSilgdZh9eCl5wS5VZJAmhH/rOceIVle5LJoAMUKPtz1d38MDbwvzvd5CGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48A081F0092B;
	Wed,  9 Dec 2026 03:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787256;
	bh=V2WY6HVwLy/QXRE/01u+vjqshRn5i/WYm2POmuLNlTs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=g1WG6Q4+9IAbrpapOF++v+P0ciRj40nkYgyOMSU1oEmy0tSgMAdG6S9Zn/iUW4hgI
	 z7t5IYhE+Tu6vonnayml613ZwVczgGrjUeKu39Es9AQ3TcmF9g8ilSodSeyvrNlcYK
	 Wo1NGjaqkvVrdLPEFRIZtALFdw6YIo5bWWn4L6z2n9iUmMKR7/BNpa/0WLmwKcb+rV
	 SIJ0ekzQmzrV+avJlJrqDyVMAIwIopFeMXUrONn+pHDM3026iik0J9g3ghBLPNdzuE
	 9OwOsDQo4l6Ow1ZDcIboVKvm0HSBURg+Ut+Vl2Y76JjdKs4njrDy33Rsdz6qtVU6tu
	 MhcaQzLJHDOXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BB7A516DA;
	Wed,  9 Dec 2026 03:34:15 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 10:33:37 +0700
Subject: [PATCH bpf-next v2] bpftool: Skip cgroups removed during cgroup
 tree walk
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
Message-Id: <20261209-bpftool-cgroup-tree-enoent-v2-1-db44ef6becfb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQqDMBBFr1Jm3SlNtIJd9R7FhUkmOqAZSVKxi
 Hdv8AT9u8/jv79DosiU4HnZIdLKiSWUoq8XsGMfBkJ2pYO+60aVoFl8FpnQDlE+C+ZIhBSEQkb
 VaGcetW37lqAIlkiet1P+hrLDQFuGrpCRU5b4PV9XdfJ/DlaFCn1lvHXO1L5yr2HuebpZmaE7j
 uMHoLmMac4AAAA=
X-Change-ID: 20261111-bpftool-cgroup-tree-enoent-162db54c9a9e
To: Quentin Monnet <qmo@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Jakub Kicinski <kuba@kernel.org>
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796787254; l=2433;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=6SFanYaiYerY9mbJRJHjeEOK11pniHgmbDMwEq7Lqh4=;
 b=4G/LX83ufT7LOcAXIll2xAn6Ji7Q2FNeVaiuWLikIz8fQWyO69rQ+cuQQ90+ndu/jNabJzN+c
 ttWrQWPGjJQDJkw2Ok+3v+tENi1U8IG2YwFrLSpVPPz3wWYllH55KhX
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

When a cgroup is removed after being found by nftw(), open() or
cgroup_has_attached_progs() in do_show_tree_fn() returns ENOENT.
This is treated as a fatal error so the walk stops and the rest of
the tree isn't listed. This is common on systemd hosts as
transient scopes are created and removed all the time.

With "systemd-run --user --scope true" running in a loop, the walk
fails within a few hundred runs:

  Error: can't query bpf programs attached to /sys/fs/cgroup/user.slice/user-1000.slice/user@1000.service/app.slice/run-p126141-i75408.scope: No such file or directory

Treat ENOENT as the cgroup being gone and continue the walk. With
this patch, 2000 runs in a row complete without error.

Link: https://github.com/libbpf/bpftool/issues/159
Fixes: 2058b38371d0 ("bpftool: introduce cgroup tree command")
Acked-by: Quentin Monnet <qmo@kernel.org>
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
The ENODEV originally reported in #159 was fixed by 98b303c9bf05
("bpftool: Query only cgroup-related attach types"). This fixes the
ENOENT race that still breaks cgroup tree on bpftool v7.6.0.
---
Changes in v2:
- Rebase on bpf-next, add Quentin's Acked-by, no code changes
- Link to v1: https://lore.kernel.org/r/20261111-bpftool-cgroup-tree-enoent-v1-1-f3bfcddb4f3d@gmail.com
---
 tools/bpf/bpftool/cgroup.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/bpf/bpftool/cgroup.c b/tools/bpf/bpftool/cgroup.c
index fee1a260f6d1..be1c9d5a3bd4 100644
--- a/tools/bpf/bpftool/cgroup.c
+++ b/tools/bpf/bpftool/cgroup.c
@@ -463,12 +463,19 @@ static int do_show_tree_fn(const char *fpath, const struct stat *sb,
 
 	cgroup_fd = open(fpath, O_RDONLY);
 	if (cgroup_fd < 0) {
+		/* cgroup may have been removed after nftw() found it */
+		if (errno == ENOENT)
+			return 0;
 		p_err("can't open cgroup %s: %s", fpath, strerror(errno));
 		return SHOW_TREE_FN_ERR;
 	}
 
 	has_attached_progs = cgroup_has_attached_progs(cgroup_fd);
 	if (has_attached_progs < 0) {
+		if (errno == ENOENT) {
+			close(cgroup_fd);
+			return 0;
+		}
 		p_err("can't query bpf programs attached to %s: %s",
 		      fpath, strerror(errno));
 		close(cgroup_fd);

---
base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
change-id: 20261111-bpftool-cgroup-tree-enoent-162db54c9a9e

Best regards,
-- 
Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>


