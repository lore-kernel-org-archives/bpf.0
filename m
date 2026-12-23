Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001809;
	b=AUcdSA7Wsr/afqsW1rL8f29wMISdRjWC25GC8IQo6CczVEugWXI9D5pgX/L3gQwzWEpI
	 PPNnD+yi4Bg2+Q5yPaK+r6xNmMybGTjoM1VzobOPxmfjbj73vfl7j1dP+TvXfZCpwEOrP
	 z3GjCdkSuJaGK/TUBrTXEbBBJvzkxkOgafyqhHVTxV3/xycTjM0ATDfb2xTks4+fg/BRq
	 hI4kWO2DArSoslU8BL9N9hHus3juKOJsSnIvJ9JRApxx5hC1G+2NO2jq55Nw6WkF/y2RA
	 us9Mw+fn6sSJgmleSMU41y+06KomWIDvlQpTL522Dzck9TSvbtl8LnZdnd8sQ2PPhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4gyLy+bKW0VZf/YUnOZV9wdRLlJzjRh5NAMzeVIRni0=;
	b=LZh0VuPmPcmNEvdFIsx5wWWMOaZ2JTG1IuabNFrxjSjuQqv2rjgCdT+DivTPgYcbCCrA
	 k5ObfMT8C22e14an8tOcaGYrXsIpC83JECXUn87IK+kq90u993rumo7ANFkBLLMEPBifk
	 5793swF9FNb1K8VA2QnUWzKptQ186Qoi4W8sq+DRoKW3otRZyFMAb79xKbsE2vVDQe6kV
	 6d/tcpjV8ybWsAYClbC3uo/F5bQw1yoENp8BURmzQETLEh88vPUAQRgovvoyj44zzp7ur
	 SEV2bRc41fwuTyAHreEanUt6OQFfYn7tYah8Zm3qVcJHLqIY76nbSLqiQlkJOBpVGLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Um81yq/G";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A36606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 04:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Um81yq/G
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7607efdb3so12527765ad.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 20:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001808; x=1798606608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gyLy+bKW0VZf/YUnOZV9wdRLlJzjRh5NAMzeVIRni0=;
        b=Um81yq/GGny/JC0fBPjM/oReuiMFLsZvhgAttERZxkLaX9jx5FLyZjBvtpf24leAY0
         K0obVLa28BGkF5AnWh6xb7pwKQ3Wc1XDjEeu1B1pZrVprEQOcobvFN+UYVV8OoOcxpcF
         pSX1+yCo+QSgV/2yDAUMDNfOxw/Lyon/VcdddDaKqulWUW8tDt9gKOqtkJagQZwqcPxW
         ui+OfEAT7aK0MGEbrldO3vPRGaIwK9Cqc0vW/NfsHkF9qju4uzME2iktyPQnkVpX4fXE
         +NQUPXyg2pPQT/b2MN3JEKU5/0afmp69phkTvaEidyyGYRm4I++QJXalgUQ33E2nhiSx
         GO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001808; x=1798606608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gyLy+bKW0VZf/YUnOZV9wdRLlJzjRh5NAMzeVIRni0=;
        b=ww3KeBdm93Ad8y5/QD7HgWtWs3LEFhG3Wzs8sElu9GsjCZqIZJg6PovQh0q8TefJ5h
         mA/9XoMc/Q88TVa+9/8bJmHKRQdt+UkMvRpUw05xjSNr+J2HgvvlUinqb3Lak+pUX3e1
         krI2aO1Vw0uRLf8+QCIRWol5oiwe3sXSIG/+jgPLwmk06YaHwbDrxhdKTW3Tf45dyzbV
         m2U+kGBm9jSA7+9jZj1K6NhXh1DYRLEzDb2QgJ2FHpl8cunglnQySsdAhWN771Hng7ww
         O8a6pA9tjZPfq91+UDt0ODoW2MDSre172msLzBUYLdwPkZgSfuwcnIv8n5OkCtyjLABx
         iNJg==
X-Gm-Message-State: AB4q+uHnRGpHGlZ8ZcvYPSGTwISrqTmbaNuClmn8XIe6i8qOFyxLuqh9
	bUNFsBKC7paNdHDDkpL3p4Mv6GDXmzcdaQ3lX1fm/yfCFFLjkFmDiFHwMc0qPTZY6as=
X-Gm-Gg: AZFdTZcN4fAZnOhJhpX2xo/K7+tJHxABTRLMswAFpgg1Mhq2W+UeKTJoupTq6jtX3XX
	sOdMX7Kdqq67mteG13LlS4KkhDl6mtfxsFZmRtBIbw9Z8oIGYi7kuVI0rSjImFFuCYuNVFQlFFs
	V/AfqBnwI7+HExohtBwsAE331tJUl55ii8cY9GOp+eiyHGdlBojF1uUfnc2E2c+TYgpTjZXn0RE
	Knrb5fCtvCgtnuyosFX8FM/5pMeGDunHe6OAYg1m3OwKDR7/5+O1wDJjY8mAZp2QVV5zHhyNqaP
	VWmLbqk4bHxOAOQPs9wiwIDg5nEfU6NIGWwKLABPvQe1elCiwr88vxv/e6ZWBMtPuZNsL2+27jN
	0garmwu49Omgi6W43yQk0N2m/BpRT9NFO2GPOZLirjVGT0rIDd61ldp+gJjCqF5CzdQOXXieg6J
	sduZ8D0qhJotJEaDsmODoqQkkMbFnk188VKwCmfXpxfMiBwMquFcD4/NyYTFR5qzcPFJRVX0lmO
	yxOzhLF7p5Nn28fDMzjGmnym3RYNc2GOiDAgQJPhR8LyzuyykAecosJZLOAayzLSfAlqCYFTcJD
	sxim/fB+YT/ghDdJ5TPcSi7SuiOdbI0/nL1zxZWp1IQILe3xHgdnApd1i4JdoDRjVORApiSf5b+
	u02K+lvwax0eASDr0
X-Received: by 2002:a17:90b:1a88:b0:3bb:b6dd:5299 with SMTP id 98e67ed59e1d1-3bbbb31d877mr3974846a91.17.1798001807898;
        Tue, 22 Dec 2026 20:56:47 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm10960391a91.4.2026.12.22.20.56.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:56:47 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: ast@kernel.org,
	daniel@iogearbox.net
Cc: bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] bpf: Fix abuse of kprobe_write_ctx via tail calls
Date: Wed, 23 Dec 2026 12:56:42 +0800
Message-ID: <20261223045643.55814-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A KPROBE program that writes its ctx gets kprobe_write_ctx set, and
__perf_event_set_bpf_prog() and kprobe_multi refuse to attach such a
program to anything but a uprobe. Commit 611fe4b79af7 ("bpf: Fix abuse
of kprobe_write_ctx via freplace") closed the freplace way around that
check, but tail calls are another one: bpf_prog_map_compatible() doesn't
look at kprobe_write_ctx, so a writing program can be put into the
PROG_ARRAY of a non-writing KPROBE program, and the latter can be
attached to a kprobe and tail call it:

  ctx-writing prog attached directly to kprobe:          Invalid argument
  ctx-writing prog put into caller's prog array:         ACCEPTED
  non-writing caller (tail-calls it) attached to kprobe: ACCEPTED

The writing program then modifies the pt_regs of the probed kernel
function, which is exactly what the attach check is meant to prevent.

Record kprobe_write_ctx in the map owner and require it to match, the
same rule the freplace fix uses. A uprobe program that writes ctx can
still tail call other writing programs, and the owner is set by whichever
of the caller or the callee is seen first, so both orders are covered:
bpf_check_tail_call() at caller load time and prog_fd_array_get_ptr() at
map update time.

Note that this also disallows mixing ctx-writing and non-writing uprobe
programs in the same PROG_ARRAY, matching the freplace check above.

Fixes: 7384893d970e ("bpf: Allow uprobe program to change context registers")
Cc: stable@vger.kernel.org
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 include/linux/bpf.h | 1 +
 kernel/bpf/core.c   | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index fdbf638300fc..8fe0077de7ed 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -297,6 +297,7 @@ struct bpf_map_owner {
 	bool jited;
 	bool xdp_has_frags;
 	bool sleepable;
+	bool kprobe_write_ctx;
 	u64 storage_cookie[MAX_BPF_CGROUP_STORAGE_TYPE];
 	const struct btf_type *attach_func_proto;
 	enum bpf_attach_type expected_attach_type;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 0b8456f2dce9..8fdf054b55eb 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2536,6 +2536,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->jited = fp->jited;
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
 		map->owner->sleepable = fp->sleepable;
+		map->owner->kprobe_write_ctx = aux->kprobe_write_ctx;
 		map->owner->expected_attach_type = fp->expected_attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
 		for_each_cgroup_storage_type(i) {
@@ -2548,7 +2549,8 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		ret = map->owner->type  == prog_type &&
 		      map->owner->jited == fp->jited &&
 		      map->owner->xdp_has_frags == aux->xdp_has_frags &&
-		      map->owner->sleepable == fp->sleepable;
+		      map->owner->sleepable == fp->sleepable &&
+		      map->owner->kprobe_write_ctx == aux->kprobe_write_ctx;
 		if (ret &&
 		    map->map_type == BPF_MAP_TYPE_PROG_ARRAY &&
 		    map->owner->expected_attach_type != fp->expected_attach_type)
-- 
2.47.0

