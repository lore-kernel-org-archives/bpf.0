Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503680;
	b=IGBecM/BVSBtlke5Rbi/rIb2fUZUMqQ1Y+kXwk4HOZMDgEk7OBCFOqEYyhZXmUGcQSH+
	 7HhMKu4cLhGf9OckM6m50i7cWpdGPT4SR0Z1QlDTEggKqJsq/onb3IRGP35HB6LJD2Lvn
	 ptnIRBwbdd7R9Kn5Csjk/1/iNEqSHcpMdB9DR++9mTbBnQVBvF4e+VJzqFpF3Uu7R9gz0
	 28FQ1gh8qEg5MdOVjk2soqh9MY1H8ZzOns4vnIx8FdIxuNeQNX6XEjWiEeToHSaAPRhQm
	 pe+FqZGdgEcFUdQe1c++5bgdgJ2JILbYD9AOn9dVi8eDc4g7C8e8+loRWu51ieoG2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Ttn6MAyXI2VfMxLPtvI5q1UF/DAUBWKZRVXSyyVOP3k=;
	b=vqEuFKV+txBexgbcDLZw+3IORC0u8Gtzi5MpZ3tOb4YnfPfpgbbqO6dFigbqpSexdo8B
	 p04bXyPPOvxVI51l4jQOdSK3CW7oaAlYpN3zzk/mfspNjCd9KqulQT8DTSPaWEIBbNhDn
	 QlPfRvF89XiDfckvu1xcMfrDYl76tk+NjNsfpsE/7PXeDb6luZb1QWnwMCu1JAVPTfrbG
	 8Q5PlSSKTKoJRnfB6JtIF5hKhzy1Y3GOPNfMBvSgMrjWGEegS5EZqokgLaCUAZNr1N27j
	 owAbktMPyIEzPmFUBmhfKJJ4zlM4TKBHRROhCII+4Ys3YrAd2Rhl59WnmLsp7Vlw4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iHCHF/+p";
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABA3606A31F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 20:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iHCHF/+p
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a08903566dso2259399b3a.0
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 12:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796503680; x=1797108480; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ttn6MAyXI2VfMxLPtvI5q1UF/DAUBWKZRVXSyyVOP3k=;
        b=iHCHF/+p9Lcszc94tLtOeLcSqaAXGhcTzqWQqthP1Ana/6gnre6MNde66ILeRON7hW
         X5QqnXBNwiXgQ4y+KrvSHxWGJuy2HUK9GNrB+oJgURFY9rT4sVWlpMwQN4bdfokpJjLf
         cH7S1Y4c6rEBKhHdqRfF7uXo+Y3vC4a4eR20Y9QyqQliCpfe0ie+TR62aniPvMj+bX+p
         hKWiB/Wkg4c2xiiW21FOg4Yw+9Web5DjEebIaV4AGQnYpLC4hO2C9PGnHVe70pcg9+Vd
         tm2N8So2BcVQK62dH1Wc0vdgavPjgPRrMP91Do+/pzw7PVpYLCjibbVV6O0z3H9tpGpd
         P1eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503680; x=1797108480;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ttn6MAyXI2VfMxLPtvI5q1UF/DAUBWKZRVXSyyVOP3k=;
        b=sEPisfpnuPIg3M+vxZXXxND0Mf7Yu5Yy1Xh6Xs2C6OzQ0PhYpuNQAyn4e0MbtwXz1v
         BSjcSFCSukzGxraMISZ4oT9Ymek8BBL9kAAaB0R+DOo5Xg7rjIbj4oDPR/771a/wpEkH
         hIgwjvcSc0XaeVouImwo6I8lcioj/0+9IND0sRTxrH46Hdz5gv19D2psjzZoczAvo3CG
         u/OGOqjHK3ymw+//DSSnRAehqPbTLHSTJIP+xFOwn8lypHLgUiiQJ7DYO+DV3kDz1WmS
         lg9RhYFTQ13VNqP2Q4e58sEdSXzgDnRqOahzsGDUNOIoUfoeRuj3S/4j7qovkVbViM3D
         LooQ==
X-Gm-Message-State: AB4q+uF5u0ya7IZB/XDkNsyzZ18tgsQHy9XQyS2qYvnrv+oTCS6saxKR
	Vvfj8COpb0wXGM2wmKbK5hSCjSe6mqDgjEreDcT6dpPl2M4vrjJqe0CwqviproIneD8ZzNZ2mKw
	c8AXvOhTGPm6eSn+mPIN1Vg0O6EBM/0Ocw7RY7867U0yMEmrcAkF3x31AgEViJrmptCQxGEYHRF
	/Zp7G9d0/VBAKZg1jy0843npwBax+DGE3qgB6D+TdElcRDUbGKcKXzXRNasaQhRfPM
X-Received: from pjbok17.prod.google.com ([2002:a17:90b:1d51:b0:3b4:fbee:a0f4])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5306:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b5e063169cmr3530039a91.20.1796503679274;
 Sat, 05 Dec 2026 12:47:59 -0800 (PST)
Date: Sat,  5 Dec 2026 20:47:58 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205204758.954959-1-zhenwenliang@google.com>
Subject: [PATCH bpf] bpf: Order map writecnt against frozen for read-only maps
From: Zhenwen Liang <zhenwenliang@google.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, John Fastabend <john.fastabend@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"

Updaters increment map->writecnt and then check map->frozen, and
bpf_map_is_rdonly() reads frozen and then writecnt. Neither pair is
ordered, so on weakly ordered CPUs (not x86) the verifier can see the
map frozen with no write active while an update that passed its frozen
check is stalled, as described in the Fixes: commit, and still writes.
That brings back the issue fixed there, where the known scalar "is not
guaranteed to be exactly the same at a later point when the program is
executed". It needs both reorderings at once and was not reproduced.

The update side was reported by sashiko-bot [1] in the review of
b707068e0ed9. Add smp_mb__after_atomic() after the increment and
smp_mb() between the two reads.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Link: https://lore.kernel.org/all/20260707195600.5C2851F000E9@smtp.kernel.org/ [1]
Fixes: 353050be4c19 ("bpf: Fix toctou on read-only map's constant scalar tracking")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64, W=1). The signed-loader check added by
b707068e0ed9 reads frozen and then writecnt in the same way; it would
need the same smp_mb() between the two reads. It is not changed here
because I have not analysed it.

 kernel/bpf/syscall.c  | 2 ++
 kernel/bpf/verifier.c | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 91d078b..a23685a 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -122,6 +122,8 @@ const struct bpf_map_ops bpf_map_offload_ops = {
 static void bpf_map_write_active_inc(struct bpf_map *map)
 {
 	atomic64_inc(&map->writecnt);
+	/* Pairs with smp_mb() in bpf_map_is_rdonly() */
+	smp_mb__after_atomic();
 }
 
 static void bpf_map_write_active_dec(struct bpf_map *map)
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 85fec1f..0202479 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6363,9 +6363,11 @@ bool bpf_map_is_rdonly(const struct bpf_map *map)
 	 *    side have been completed. Only after that point, it's safe to
 	 *    assume that map value(s) are immutable.
 	 */
-	return (map->map_flags & BPF_F_RDONLY_PROG) &&
-	       READ_ONCE(map->frozen) &&
-	       !bpf_map_write_active(map);
+	if (!(map->map_flags & BPF_F_RDONLY_PROG) || !READ_ONCE(map->frozen))
+		return false;
+	/* Pairs with smp_mb__after_atomic() in bpf_map_write_active_inc() */
+	smp_mb();
+	return !bpf_map_write_active(map);
 }
 
 int bpf_map_direct_read(struct bpf_map *map, int off, int size, u64 *val,
