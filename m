Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783383;
	b=c1bUbbuiK8Kdqd+scA4GP9xFQ1nro4Zg9fx9NpGStivVs6ozZOk7T6aJLAvjJYnwFb6w
	 SQ4mVZwZEqEWjbfBoVT/8ch9pmvl7J7ujm9a3WH/osocLYuHOJ7mTw0AiwPefq0PfcTOG
	 ojbm/heSre07BID7YJmV1a9izh5tY9NPO+LRec1SrvF+fjbSBZ3uNZyqweZuEI+rluQvO
	 FuLteqLG3lE5gLmfFjE055l7izSeInsLnnD/2ZQMMC7Bi87v+hEyrcdCDcBVI2fJS/Gd3
	 Gl17IBBj5RpJ7PsiyxsiunUTVasP5ZggAzLNGw9a1z2YQ/1xIzEx26zsO4JA0I4CIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783383;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9Cc3XalS+k3LmZtugPfM9wIqhSrJkofqI2ZVGU9LFug=;
	b=F66ayZ7WjjPfC+8SUjFeitGlLBeayeLBi0V7OrbvZPMLGVt189HeVmE1xKO32FXOuPBJ
	 tGYvziFShjeThnaq8iCs9dF1c1bbRwBQmq1JEy+FmYQVAhjHDDnBoNUJiV9vpfClrqDRZ
	 YJshgcVrFVOXimEjBgHPsO4ra7XKatoDyrLM+P3x5HAB2ZdI8SWTDj7v6OVr+CYWYp804
	 4BX29ynHBrhVmDLUTAPSuvMHwKv4WV1Kz1cnBmugH+3PJsMZHzRDS0GL7zIJv7xulAKLo
	 +JqC1YI5DjiDevluRUjrc7oGNQ27vMFFpl6X+aDpKPpqQ9CLmrVJKe7XPOTFUKxkr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=guysXRyG;
	arc=none smtp.remote-ip=95.215.58.55
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA2C606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 02:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=guysXRyG
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3AWR0QBxb/HNG3XTpm5PGKcnZMCMId0iVCYSQk7Sp7U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783380; v=1; x=1797388180;
 b=guysXRyGnsltiUWGoSOO/RluwWNq0Eh6lfJjodxO6xuv5doitduUOtmyK6+lU6vnlVteOq54
 4zK49q5lHwxP596qvNfEIXlsbhYYBfPlrhi1w5TilRCAaPqhQrjRwybDrcJ/pHb49h75KdIgQ1d
 UOph2x1S3tYTV2fi62jmlaOI=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 42b422868cb88ab3;
	Wed, 09 Dec 2026 02:29:40 +0000
X-Mizu-Trace-ID: 42b422868cb88ab3
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: qmo@kernel.org,
	bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH bpf-next] bpftool: Fix exit code of "link show" for a single link
Date: Wed,  9 Dec 2026 10:29:30 +0800
Message-ID: <20261209022931.120309-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

"bpftool link show id N" and "bpftool link show pinned PATH" print the
link fine but exit with 255:

  # bpftool link show id 1
  1: struct_ops  map 4
  # echo $?
  255

do_show() ends with "return errno == ENOENT ? 0 : -1". That check is
for the loop over all links, which stops when bpf_link_get_next_id()
fails with ENOENT. It does not apply to showing a single link, but
since commit edd7f49bb884 ("bpftool: Show kprobe_multi link info") that
path jumps to the same exit in order to call kernel_syms_destroy().

Return the result of do_show_link() directly for a single link, and
call kernel_syms_destroy() there.

Fixes: edd7f49bb884 ("bpftool: Show kprobe_multi link info")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 tools/bpf/bpftool/link.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/bpf/bpftool/link.c b/tools/bpf/bpftool/link.c
index 5cffa2d283b4..546b9e257ce7 100644
--- a/tools/bpf/bpftool/link.c
+++ b/tools/bpf/bpftool/link.c
@@ -1310,8 +1310,10 @@ static int do_show(int argc, char **argv)
 		fd = link_parse_fd(&argc, &argv);
 		if (fd < 0)
 			return fd;
-		do_show_link(fd);
-		goto out;
+		err = do_show_link(fd);
+		if (dd.sym_count)
+			kernel_syms_destroy(&dd);
+		return err;
 	}
 
 	if (argc)
@@ -1350,7 +1352,6 @@ static int do_show(int argc, char **argv)
 	if (show_pinned)
 		delete_pinned_obj_table(link_table);
 
-out:
 	if (dd.sym_count)
 		kernel_syms_destroy(&dd);
 	return errno == ENOENT ? 0 : -1;
-- 
2.43.0

