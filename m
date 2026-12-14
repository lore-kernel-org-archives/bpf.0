Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273581;
	b=pq/Bj9J3X7rV/Mj6dnF9P/f9gl8blZRyxSytUkFhINOuK7cSyThL4xu8QQfHmHpYa4f+
	 gb7HgPey6EGP76JITpeJxnOYwsCNgA760i8RjHJrX9SUc6+5JVb7CdOoxhz68204cnO9k
	 wFgaydceKbbD0I3kFy60I2Tb4l0ApTnusFNE47Z8RyP+4/k6HRAE6r5KGq1TDnm8A0G6U
	 wQ7QGBJqEJABW4d8zQSbX/3ZtgPWMxfajh4ytfdeTZIDisAZIcHqiA/6Uc0r9texTh1Nv
	 9dpARGL7u5w5kjbWhnOmkk1I5IX9YtWsp8nEc/Xk7cHm1InToCH0lKMzWEyY+Q2s3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273581;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E4ZOqtNIGgjl3QpMe37R3wtBgTH/QN7O5KjVhJUrYqA=;
	b=HVCksiG8pJ0IKUfjC+bymPX6vpIZt6pqcjMEWcOQey8vk1L5vn/ShAlqg4YRUsA33F81
	 PHydLNorId2yVrUDBQf3R4JmyuaJRWJWiP+OztuPgIIrF42hoqpkG2rNzuZ7m7NbPUusi
	 QRByrpiGuJsZ1MXUoCVVKqKvU6NbvchagK/ShBXY2Qu3Fjclg+xf6GdgqK45UzIkfl9me
	 NJGX0TJwtewIacESlnuygxQBqzFy9s+nxfji0eeymOekIFfqhznEGSGQxXSGcQtmEcMlk
	 xvbJOHArXOd858sKtsrnX9c0qjgeg+lDVCNLMW/S/YgB84oworPsBlAgyrCrW9qzj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWpQvPNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9FA606A31F;
	Mon, 14 Dec 2026 18:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWpQvPNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF7B1F01564;
	Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273581;
	bh=E4ZOqtNIGgjl3QpMe37R3wtBgTH/QN7O5KjVhJUrYqA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SWpQvPNjdEOqE01VKCKsF8E7qZSANPW5ShF7bClg+Cb26CUUP/YjnskdD8O2ULzRF
	 05uCNqCJsaPKrVtLPXhj/KUnbkRxHOgmd5gFK6VttesH+vXqnXkKrHtA8vXfaYhS+p
	 vyaadKmlHC9LFmfdxBfEBTtw0XqnAB6ZCdDDUjw0blJV/rPrtimZNY3shvShYsIDj+
	 zC2Igvh6tG2yb3HJJrKkmxvkUAiwRaa8T7ocvj1JZpwgKY3iTHTnk/OfuxHj/8E+XP
	 eMjOBAycrbvPFnXC8yGEXQMlnNq8MZK+NbIvGOeosNDLnobYIYKAYBXY5nZ7gQDksJ
	 K8hE6VUfkc1VQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:23 +0100
Subject: [PATCH RFC 10/10] namespace: don't allow page faults under
 namespace_sem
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
Message-Id: <20261214-work-lockdep-nofault-v1-10-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=937; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0cta1I295htukldG0+vE7fdesyajfhH8K5ULcisr1To=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe4OgrWIskMNekAr6ryITHlngnN3lJW9J6om
 8Kgz3Ga1HmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3uAAKCRCOsFbVPuyx
 LbfwD/sE4gUY2jmZWEgY67M305rLv3DdenH1AH6HWC51xZMgPPUHtxo0HsYlvoNKgc2UNmuTmkI
 8EKg994PCHe1/j2inTG5hLnLrExddXcSPU7SQ0kSADVdvcwa2PSudp0uN04JEh4keCsioYrWFwm
 J+OTQWearzQ5ylHx2NZRqZje1PigZeFbeq8f1cLbAbimCFQHA6OeZ53P/UVOmWyl95qNthWGQpw
 G6yKNFPnTDy/yU9dHSNCiRd3+3VHKpHymalDPuvs+jM8yh2M/kFCYv01eZSjo7iS8YnSLrd7dBy
 Jt0k3sg7rFm2ST/BYFsMWGb2BSm1XGE+cdVgNEIG87Kplu1JfyA0Aef1SYbJs4ZEJ7xLvtjmMdW
 bzTrxr/vt2OseZKRuLStqQpp7XLX38qJUMi/xtcwZ0vhUhvrljgzvE7IuE/VXF1SITWXy3LDdF2
 NJMoOKLtBVgdJfEKC5imuSHAMMxZJwmt7MZmK9mFJ6RO39H7TVnF8diXEJim/rgq57DBgSJwvis
 /8KFdKWcSuSPcZbgELzhZgXmebeo8mWC7vAPryQUWEA3G66V3aywynyw5wO1Ve2Ufexo48YyCAY
 u54DXG3Sux+6WY7PwREaUyI0q81NIjrO0yKL9Ikgq4QuDeM+p9DR/XInmTf4gLX8X/4Et/yJ/yp
 HrVZ8D+pwauKRig==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

namespace_sem is taken by everything that changes or walks the mount
tree. Nothing copies to or from userspace while it is held: statmount()
and listmount() copy out after they dropped it and seq files copy
after ->stop(). Let lockdep make sure that it stays that way.

Note that bpf lsm programs that can sleep run under it via sb_statfs
and sb_show_options. If they read user memory lockdep will splat now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 25e196c05126..7f15b4f206f4 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6481,6 +6481,8 @@ void __init mnt_init(void)
 {
 	int err;
 
+	lockdep_set_nofault(&namespace_sem);
+
 	mnt_cache = kmem_cache_create("mnt_cache", sizeof(struct mount),
 			0, SLAB_HWCACHE_ALIGN|SLAB_PANIC|SLAB_ACCOUNT, NULL);
 

-- 
2.53.0

