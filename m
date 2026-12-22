Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960953;
	b=N5IurgJluEYMQ3t1Ri1ygkjuxRP+Oco10hZ7HTcRjsLlMQDAEB+MV/2JXmu6pkclNZLo
	 ej6koT8MBRhufwIBRK5nE1yvReu1FvjJ6Yo+3BxzwRqG8zr0vc5d799+vvnU+g1z8F7zI
	 ZpOMR72Pf9abN3wRWjUzGb6QrxY0Kdo/Z8XhahACUgD/n1pfcCSy0UNDgy9l+ZXLNAyX1
	 9+7dcQmMt0QR61d+yFtBpe+e42FcS8ReitDpQvT+LrNVcIzGbVFWj0X9/J0CkzF+BiAaa
	 xfp5GVqa4+FvRGozeC3pshQmrg/GGL10U0nK5UVC10KmEVjGVYPPZSdvym2Cp0Agcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960953;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P5SxaB/u4zCaHu9Yqlg30QmiDNNla0K6tC1s2XbVQEY=;
	b=PNJuCKD2rB4bM69Y/LvKZUzOwq110kIWVFJY3r2E0s+bAq9BTT0Sf9f9TqYNarViHikI
	 e+4qrdgwPPH32HWVuc7r+liHU/0EQ+ynnAQPp4Ls75D0ban1Eze64fy4bB0FyxU5fYZe+
	 vmD3VRPp5xzPCtn0gsfTx0njF+iTKWC6O9ea8Itu72aFr6DycftvNkulKynQUR7T0S230
	 fRsLwf/FWEeJ7JQ94BVF1e/u1NLcfgwY9YUVWAaaGLrUxiV6bnZK/BdnrhffYI2hvr4oW
	 s5p3npQNqdb2ZHPWp/fuKQ65SPG3dtr5KoPVniSw1lP2X/YZDe8jYBPm2Db59bKxNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UvWin4pD;
	arc=none smtp.remote-ip=91.218.175.244
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B31606A336
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 17:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B31606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UvWin4pD
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PXDG2h3olK4QfMJPAq35U4vqvtLqPGN4u0JuCcHVxSk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797960949; v=1; x=1798565749;
 b=UvWin4pDbzFGb23rYYQ4n2Es+DF6UwT5s/94xdHG9M4opUJO7ULHiXe4PidzZKlHdRLhErVp
 DGyMMxSvaSt0Nkcfq4khqQcM3e8MFMVCh3EiGFCwRjDgIErHFh4WL+SmucdjBLLoFb7SRunP1MX
 PxlPrBCSrdSm0zZjoNu5pMOI=
X-Envelope-To: bpf@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id c4ed4f6d2db51377;
	Tue, 22 Dec 2026 17:35:47 +0000
X-Mizu-Trace-ID: c4ed4f6d2db51377
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org
Cc: eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	kees@kernel.org,
	puranjay@kernel.org,
	yatsenko@meta.com,
	Usama Arif <usama.arif@linux.dev>
Subject: [PATCH bpf-next] bpf: keep only the header of JITed classic filters and subprograms
Date: Tue, 22 Dec 2026 09:35:35 -0800
Message-ID: <20261222173535.770611-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

Every program lives in its own vmalloc area, rounded up to PAGE_SIZE, so
that bpf_prog_lock_ro() can make an interpreted program read-only. On 64K
page kernels, each seccomp filter, classic socket filter and subprogram
therefore takes 64K for a few KB of instructions.

Once JITed, these programs never read their instructions again. The
original of a classic filter is kept in orig_prog, which is what
SO_GET_FILTER, sock_diag and seccomp use, and the instructions of a
subprogram are a copy of those of its main program, which is the one that
gets dumped. So after the JIT, move their header to a slab cache of its
own and free the vmalloc area, the way constant blinding already moves a
program to its clone. If the header cannot be allocated, the program
keeps its area.

Loading does not change: the user copy, the cBPF conversion, the verifier
rewrites, blinding and the JIT still work on the page-rounded area with
its guard page. The cache only holds fixed-size headers that the kernel
writes, so no object whose size or content a user picks goes to a slab.
Main programs and interpreted programs keep their area. A trimmed program
has no insns[] left, and its insnsi, which JITed code ignores, points past
the end of the object.

Memory of the BPF programs on two arm64 hosts with 64K pages, computed
from the size of each program (about 3800 programs per host: 2100 seccomp
filters, 1300 subprograms, 330 main programs), and memcg charge of 2000
seccomp filters, 200 socket filters and 300 programs of 3 functions in an
arm64 VM with 64K pages:

                before      after
  host A     235.4 MiB   20.9 MiB   -91.1%
  host B     240.9 MiB   20.9 MiB   -91.3%
  VM         238.2 MiB   45.3 MiB   -81.0%

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 include/linux/filter.h |  6 ++++++
 kernel/bpf/core.c      | 34 +++++++++++++++++++++++++++++++++-
 kernel/bpf/fixups.c    |  3 +++
 net/core/filter.c      |  2 +-
 4 files changed, 43 insertions(+), 2 deletions(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index f98b21e904d925..457834d6dfc77d 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1769,6 +1769,7 @@ const char *bpf_jit_get_prog_name(struct bpf_prog *prog);
 
 struct bpf_prog *bpf_jit_blind_constants(struct bpf_verifier_env *env, struct bpf_prog *prog);
 void bpf_jit_prog_release_other(struct bpf_prog *fp, struct bpf_prog *fp_other);
+struct bpf_prog *bpf_prog_trim(struct bpf_prog *fp);
 
 static inline bool bpf_prog_need_blind(const struct bpf_prog *prog)
 {
@@ -1928,6 +1929,11 @@ struct bpf_prog *bpf_jit_blind_constants(struct bpf_verifier_env *env, struct bp
 static inline void bpf_jit_prog_release_other(struct bpf_prog *fp, struct bpf_prog *fp_other)
 {
 }
+
+static inline struct bpf_prog *bpf_prog_trim(struct bpf_prog *fp)
+{
+	return fp;
+}
 #endif /* CONFIG_BPF_JIT */
 
 void bpf_prog_kallsyms_del_all(struct bpf_prog *fp);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index d7bebffbb9d28d..167b77b7528ba2 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -298,7 +298,7 @@ void __bpf_prog_free(struct bpf_prog *fp)
 		kfree(fp->aux);
 	}
 	free_percpu(fp->stats);
-	vfree(fp);
+	kvfree(fp);
 }
 
 int bpf_prog_calc_tag(struct bpf_prog *fp)
@@ -1928,6 +1928,38 @@ void bpf_jit_prog_release_other(struct bpf_prog *fp, struct bpf_prog *fp_other)
 	bpf_prog_clone_free(fp_other);
 }
 
+static struct kmem_cache *bpf_prog_cachep __ro_after_init;
+
+/*
+ * Nothing reads the insns of a JITed classic filter or subprogram: classic
+ * getters use orig_prog, and dumps use the insns of the main prog. Keep only
+ * the header, in a cache of its own.
+ */
+struct bpf_prog *bpf_prog_trim(struct bpf_prog *fp)
+{
+	struct bpf_prog *hdr;
+
+	if (!fp->jited)
+		return fp;
+
+	hdr = kmem_cache_alloc(bpf_prog_cachep, bpf_memcg_flags(GFP_KERNEL | BPF_GFP_MAYFAIL));
+	if (!hdr)
+		return fp;
+
+	memcpy(hdr, fp, sizeof(*hdr));
+	hdr->pages = 0;
+	hdr->aux->prog = hdr;
+	bpf_prog_clone_free(fp);
+	return hdr;
+}
+
+static int __init bpf_prog_cache_init(void)
+{
+	bpf_prog_cachep = KMEM_CACHE(bpf_prog, SLAB_NO_MERGE | SLAB_PANIC);
+	return 0;
+}
+early_initcall(bpf_prog_cache_init);
+
 /*
  * Apply the patches queued for 'prog' without a verifier env, which can't
  * remove insns. Return the patched program, which may have moved.
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index e8bfd89b17d2a1..84d57edb24d55d 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -2477,6 +2477,9 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 			goto out_free;
 	}
 
+	for (i = 0; i < env->subprog_cnt; i++)
+		func[i] = bpf_prog_trim(func[i]);
+
 	for (i = 1; i < env->subprog_cnt; i++)
 		bpf_prog_kallsyms_add(func[i]);
 
diff --git a/net/core/filter.c b/net/core/filter.c
index dd154bd92097d4..b5fcb2f985156f 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -1325,7 +1325,7 @@ static struct bpf_prog *bpf_migrate_filter(struct bpf_prog *fp)
 		goto out_err_free;
 
 	kfree(old_prog);
-	return fp;
+	return bpf_prog_trim(fp);
 
 out_err_free:
 	kfree(old_prog);
-- 
2.53.1-Meta

