Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796194859;
	b=EkUyv9hlSPTOX7jWYVWPQBYeJHbtqf0ZTzXIm9irTejsre+zxK8RoacKxy0lLbxYy7tK
	 hklyv4bXOwrwtOBlMsVP3Rzrxg726TYqdSgaTuGsjjWBCsjWRWnluK/H6SgbUWhVOLOGD
	 +vN6A/aNkQXTl3tvhhJ6udAI3pzFb4jL/vsrpcBto+zadkA9KDn28yRVoPwww2gVZ0LOc
	 PT9kc4Vuv7vNE8DDaI2FSpmbsgE25mIwRD7xDaQdEE+56693xUBOP8J0d6vqqQVMLk7qT
	 AaPS8Od0GSvgJsC92yMhJ/3Tzzf7zln/eRhjZKgZErbVLrqtF58orYIhF3GFxGtWosg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194859;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j2xsgItY4A6ejgv9o4djkBn0a9mN/9nr8NvTQu5gWQ0=;
	b=sHZ6hoHP9f1r6j9zgpekL9aMQAN6qA2sYdTgBw7E23LYEz34EiWlKGy/qqahW/sxbJ76
	 vG5wbn5hErFWdzpIkj0GOqgOpbQcGwWo+YcPkkfWJ01F/rhhgtgyhU59eHAgfr7ezcr5I
	 dx/f89YVG6eH8tcQpkW/tRqKVU0gLjef0U5HaS1tb+JwZ+9RrhFUihrwU/nsbseFKo6DG
	 S6yTQJx7ZouPS+YyeLgFOIRF1TomtLAWddCB0Yxf59FsVxhOc2I/bkgTq15eLmJeBtQcH
	 rQ2yiszegl5/FywrosMD4OaJG4dV5q/jPdeqWh2JImIY/EsOCG77ccJPmm8nbbam+dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys2ba6kf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E38606A323
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 07:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys2ba6kf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796194858;
	b=g/mcJaKlNWxQFg5P7ChEupbB1cuSwg186H3h+VU57B7a0C60xsoyum358uRLHISQycQy
	 pdVgeiKoEZtIKOIvHTAcDIkP7Rk6yTQyqiJ5Fq6vHN7hF3uXTbWyCTx/TqEZ0dEsnAXa2
	 4+lOSFI1ZV2xKcegTMIb1/OnxY0XG8Lj3hT6Fkfw1eARPVdYOG73MM/tYkLIMIXugSgiB
	 k5Xy4pDTZplLMWeAO8Bd2o1IzVvjVXea06xVnPITD/RSj2PtEf3SJvDKlcYuxBlvqLR20
	 pwMW0mO8rlnirTZh8R3Z8mJO2bmo5x3vaXNciQTGayalK9bPm1L/HmFqhbEDifizSPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796194858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j2xsgItY4A6ejgv9o4djkBn0a9mN/9nr8NvTQu5gWQ0=;
	b=p9XpYnPUQaTuXYsNWMITTgh+XwlnWKw01zoVa37oharuXMRwXr3E0N+aO4ZyarRQf3UH
	 Kl2IKXckeH0bx+ehRp/sb/S4DKsuIloqKpNN4XS9twvvYHaOEuzKD6SbpzZaDredXFla5
	 4Efz9I0iUI+bAXJ1S2NpNDbQf2yJCFhKgsGHpKxnHgc1EuKcuQ1i2AR3k408YRhZkRpXY
	 5LTF3c3yLSIPvOn3WDAaaMoGfQYjLgt3FIN+t9e077W2Vf+Sl7OBONVHVlqqu8sE57P+K
	 37WvWh56dZ/W8fDLIjNYfnJaPVcUqgpaIJAP7dk+QHwW8vkUdjWNkIZgGAG/in2bbAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C627F1F000C1;
	Wed,  2 Dec 2026 07:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796194858;
	bh=j2xsgItY4A6ejgv9o4djkBn0a9mN/9nr8NvTQu5gWQ0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ys2ba6kfPpy504kVRrEMmyyPJe7PUCiG2QMsHdeZdRnqHlW40hiLXE20G2XYnIt51
	 ggZBJWO77yjEo4n4N+Fyd8YBFAsJ/iNEbRL2JGf+ZBOcuELAtiAUZ/GaH9Dupqew7q
	 dZ+18R3mt5rw5C6AwDQaqsnCtMKt2BbzUBRpQm2T2JHjclmjwXYbFmxWAWoF8MWIMF
	 i+MsAmCPZlD01gAWM+isAvfEHmwn75w7BiEVx4NUYKVGbPoydarxxtTLwIOp2/4K9h
	 uOCF+qm7vmTBKm6VcsDfhr/aIGtw5EDaZbm0RiRTwDh8ZGj+qkbd1BmW5sh64W33zD
	 x45O/kRaGxXqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57D914F2AA;
	Wed,  2 Dec 2026 07:00:57 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 01:00:57 -0600
Subject: [PATCH bpf] bpf: Drop the write-active count when a writable arena
 mapping closes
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
Message-Id: <20261202-kbug-l1940-v1-1-1900cafbae10@gmail.com>
X-B4-Tracking: v=1; b=H4sIACjCD2sC/yWMQQqDMBQFryJvbSA/tDH1KuIisV/7tagkWgri3
 Zu2yxmYOZA4CifUxYHIL0myzBmoLNA9/DywkntmGG0sGU1qCvugnnS7aOWcZ7KV9VdXIQdr5F7
 ev1mDsPZo/zLtYeRu+25wnh+gKMV5cwAAAA==
X-Change-ID: 20261201-kbug-l1940-88ae1676a587
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Barret Rhoden <brho@google.com>, 
 bpf@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796194857; l=4481;
 i=anhnh.4work@gmail.com; s=20261127; h=from:subject:message-id;
 bh=dXB6VzkZVppCTiXaigJc6Hi7QfYspydKvSjEDyIKCYc=;
 b=IzL/er+xWotqXGP3WysUEyepcxdadr4wVGXAv1eIzpKc3mqZjle2yXg3ITLRMW7/NOsUao1eY
 BeVI1YWOw+1D7thkrj4WXmcvr9vI/kqert6srLKsiSkyZwkExOYVt9d
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=9NJ/0SKqaFZmt1/I5XY11TZSNY2ys6RWB3gvqzrLHmI=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261127 with
 auth_id=1662
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

bpf_map_mmap() takes a write-active count on the map for a writable
mapping and relies on the .open and .close callbacks of the vm_ops it
installs to keep that count in step with the VMAs. arena_map_mmap() then
replaces vma->vm_ops with arena_vm_ops, and arena_vm_open() and
arena_vm_close() only maintain the arena's vma_list. The count taken in
bpf_map_mmap() is never dropped.

As a result, once an arena was mmap()ed with PROT_WRITE, map->writecnt
stays elevated after munmap() and BPF_MAP_FREEZE on that arena fails
with -EBUSY for the rest of the map's lifetime.

Drop the count in arena_vm_close(). No path is known to call
arena_vm_open() today: VM_DONTCOPY, arena_vm_may_split() and
arena_get_unmapped_area() refuse fork, split and mremap() moves. It
already takes a reference on the vma_list entry in case it is called,
so take the write-active count there as well, as bpf_map_mmap_open()
does. Make bpf_map_write_active_inc() and bpf_map_write_active_dec()
available outside of syscall.c for that.

Found by an automated code-checking tool. Tested in QEMU (x86_64) with
a program that maps an arena writable, unmaps it and calls
BPF_MAP_FREEZE: the freeze fails with -EBUSY before this change and
succeeds after it. It still fails with -EBUSY while a writable mapping
exists.

Fixes: 317460317a02 ("bpf: Introduce bpf_arena.")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
I could not find a way to reach arena_vm_open() today, but I kept it
paired with arena_vm_close() so the count stays right if that changes.
I can send a v2 without it if you prefer.

BPF selftests (test_progs, in QEMU without KVM) give the same results
with and without the patch.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): kernel/bpf/arena.o
  kernel/bpf/syscall.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).
---
 include/linux/bpf.h  | 2 ++
 kernel/bpf/arena.c   | 6 ++++++
 kernel/bpf/syscall.c | 4 ++--
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index a6976776e90b..71f3efd1f46c 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2984,6 +2984,8 @@ void bpf_map_put(struct bpf_map *map);
 void *bpf_map_area_alloc(u64 size, int numa_node);
 void *bpf_map_area_mmapable_alloc(u64 size, int numa_node);
 void bpf_map_area_free(void *base);
+void bpf_map_write_active_inc(struct bpf_map *map);
+void bpf_map_write_active_dec(struct bpf_map *map);
 bool bpf_map_write_active(const struct bpf_map *map);
 void bpf_map_init_from_attr(struct bpf_map *map, union bpf_attr *attr);
 int  generic_map_lookup_batch(struct bpf_map *map,
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 70a49b1200a9..ec545c89e36d 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -460,8 +460,11 @@ static int remember_vma(struct bpf_arena *arena, struct vm_area_struct *vma)
 
 static void arena_vm_open(struct vm_area_struct *vma)
 {
+	struct bpf_map *map = vma->vm_file->private_data;
 	struct vma_list *vml = vma->vm_private_data;
 
+	if (vma->vm_flags & VM_MAYWRITE)
+		bpf_map_write_active_inc(map);
 	refcount_inc(&vml->mmap_count);
 }
 
@@ -481,6 +484,9 @@ static void arena_vm_close(struct vm_area_struct *vma)
 	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
 	struct vma_list *vml = vma->vm_private_data;
 
+	/* Pairs with bpf_map_mmap() and arena_vm_open() */
+	if (vma->vm_flags & VM_MAYWRITE)
+		bpf_map_write_active_dec(map);
 	if (!refcount_dec_and_test(&vml->mmap_count))
 		return;
 	guard(mutex)(&arena->lock);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 91d078bb13d2..cec1469e10c7 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -119,12 +119,12 @@ const struct bpf_map_ops bpf_map_offload_ops = {
 	.map_mem_usage = bpf_map_offload_map_mem_usage,
 };
 
-static void bpf_map_write_active_inc(struct bpf_map *map)
+void bpf_map_write_active_inc(struct bpf_map *map)
 {
 	atomic64_inc(&map->writecnt);
 }
 
-static void bpf_map_write_active_dec(struct bpf_map *map)
+void bpf_map_write_active_dec(struct bpf_map *map)
 {
 	atomic64_dec(&map->writecnt);
 }

---
base-commit: 12e84ae1e0bd1f221eb804ecfa2a1e2105270015
change-id: 20261201-kbug-l1940-88ae1676a587

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


