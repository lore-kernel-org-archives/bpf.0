Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527235;
	b=K7KDprrzMCFaWG4NDhFOqjwMGggAIr4NC5lz72PEVAxdz7k/K0kjKBwmlScVhO7cR0Bh
	 OyzaFT/DkTABLhssaYBnD8686ao8xZgFawJQOh1EsIPJvNeJ8qh6iPwlJ+GGHxBFvdJmQ
	 tHXaN2N8OeU+y0aDOEsgkewrN17GWhGCFeY5v83bF0axuMfVifNf5ET2QKhbK/wKP9CLb
	 NgSKutvauRbC9/EdkhAXAZRh0yTjVAdaj+uI2+JSyolsJYPpASoSdtiDD3VN31akNf1dy
	 N2DAoKqrgstoRAc/XFi9JaFvu458HZNqu3ZGt2SuIIDjZ6qmN8VNyA0vlw3SKcv+VEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=DRbUGoEJJ4ecackNF4ChqyzhxGnseH5AKXb7LAikhEI=;
	b=WknfyomtnlnPBX6Z8Ig997NQvpBqPt8gvbJxLEwUSRsiE6n8GxWiyJEjeKw1pvKDZfNJ
	 l9M9wmpbZGCEE5zKjhztHSZ6mdJjETXj4WKGNBx9Unc0cJgige/8RvoUzZ0TnyE+Y7w0e
	 icKWJehQBmjnL7Av1HDuX6PY9/FGfsZ3AA2gnaWK93JEEcY0UyWTjvSJf+aDnZryyGT7g
	 5IenxiGKXcXRLXwC81FsZOJNw9+Nove/DFgquVIEmzSp64Bhkef/SdblxEkaWPjIQFNlO
	 HVVqmE46+izWtkbprAAaeiI2UYVrilsNbtMwdAvajXtqeQO1j7h27asP0hdipC0Xsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv8OaLGN;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAD8606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAD8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv8OaLGN
Received: by mail-qk2-f11.google.com with SMTP id d75a77b69052e-53503aceef0so5732751cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527234; x=1798132034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRbUGoEJJ4ecackNF4ChqyzhxGnseH5AKXb7LAikhEI=;
        b=dv8OaLGNWnripsIeaRqVfdmQBGkWSU6fPobYvtqob1RP8ln4iWGmOCTntkyDgwfGc+
         uN9Ph5WO/FZ06foDxw1wK7vnfTPkSwVD9NaemjSqfK/WD6oIGMD3eU2h405Po9nt9pfz
         f22nltg+UsNn+lx60nThm+la/3Rjv+unFarf4+aTFjEu3Rlt6mMNle7J/s0iopERLSly
         Zh+a1ZXQw+Ri3eP1x/8zZDerroXvj8WH6NJz6otTn5jKi2/4+W68VSe8Y6Mdq4dttzfu
         0a1tTGEdAMx7Ebd9v44QJMzIJ88bu7rapNBSA+cUKRHNtKYrOGNA9FtNY73K6oEkBqsp
         /BEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527234; x=1798132034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRbUGoEJJ4ecackNF4ChqyzhxGnseH5AKXb7LAikhEI=;
        b=ksgGJhMpxCQK3GPhQBFhAQsE5BWYtBFuMJBkJSgFzOg1GvSvp63mtqlPuqFxscBES9
         Oy1COEtmc+El4wYUnUxUMbJlsImYBwZzzKBHDywp5WCe5oGRtU5V5+60mNjdeLXf/CeV
         gIzCwp579JbRb1fWYiO2WSiU89+D1AWIKB0cebnel0sNfsMYvHdm2+dIXzLLeku2Xf6b
         6Z59FlJff0aFDWMGyyH/r1ttAX1pl4tF68KzNOc4ijT80zZACNrw7Sij8wjhXoautVt2
         Lj6RsoYtYzVe9soqd4GLWRRaEZWo2t37fk+Pfozvq53WWN6a5Mp9hso3+new9JN02b9n
         s92Q==
X-Gm-Message-State: AB4q+uFMywvX1z8NVSlwJXGJ2bcr0ogFKcUZq6JdslbGTg6HbXjwktk3
	2KAz5zJX1cgiX2qdJC0L6K9AXo23csnqX3Y6ONVgrcqAEv+GHXvURAfvVo4+K9rJHzk=
X-Gm-Gg: AZFdTZdwTCMN0oXplUrQP1MrDmlRiwXN1FoxCp5ro8SOh91U/uRTKw3lpnIGZe7iLqn
	YEHLqGhY6LxNo72Px3c0USyR4pzDjKVrF6HwHl2QrEDx4Q/P3GqGm7QwT/GUDgcg6plYlt43Eo1
	acP0APQrzeHQ+d1PZ54Wa/DshXerBotmoOtHZSwbKwRbM7qhYmqG/ZYIgPujSN1oMq1Ek7URUsL
	0XisTZfzNM4uhF5t4YDcJeJp3/5zngoxSlwkMvH3nFeI8QBuUiZu81vzlEg7bkUIQTyZak4rmGu
	R0Aw7KE2eMHO2xwOqWVjcm3ctUhSVrPPB0vbVi2gtphgcfdU0+XxYThryPAxN19b86mF/wziSI5
	eqcpgu4ZSpIEH/xi+P0zDbPQ58vPIhpvdaEFQGmfSJTdy1/9p89DfbDBrNWdxQEswoz/h+SmGge
	i0Ncvleors7vNxPGqZIXUmJWjsPA9Ooxo1eB/1e06iquWUNlVG7VXoR7JLOoMpsXwRPZD86VSoG
	yG6FIR1/UV1XwMvzXFone8IKcPxYBNy+2lPpo/l8sI+WuyhJcy5IzdTIEwQfhl0tzPyGisSqoJB
	V3GpCUWScJ63BhHy3ZqkfZKDMiCELWajBzNUcs2aNBEJ2pJ3dnG/LYZxVaD//4kGci3yAZ0zApK
	xirkqqYkiMS4myvpwhXq8i8+WjbC4I5UESJyINFvDSZwIdti7YNNhnbDSlQkkK8co8Ya/E43LvP
	y9FhA=
X-Received: by 2002:ac8:5995:0:b0:560:3e17:2d41 with SMTP id d75a77b69052e-560508e84a9mr37446931cf.7.1797527234081;
        Thu, 17 Dec 2026 09:07:14 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:40::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ca49esm49757451cf.22.2026.12.17.09.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:13 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 17/36] bpf: Factor out queueing a deferred arena free
Date: Thu, 17 Dec 2026 18:06:19 +0100
Message-ID: <856f03a98122cb2be55105afa312893efa0b237f.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1411; h=from:subject:message-id; bh=4QT13dE/3n53+aE/fJhmNwVtCWgk8+OF6U8/krZLc9s=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTK2mqTh+zjbDdSXh1mm1PTMTb9lm1wgbau7x+usQEPdk 3t+OUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATMTYipFhsnUzm5K7WuSVx9m2dzIn3P r5amV5RK+O+rxzOzmFlFZEMjI0XS9l+PD1w8OXCYvvHo3euPLD9L3Pp0cxRr+Q2FAbmTCDAwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

arena_free_pages() queues a free that cannot be done in its context on
the raw arena's list and kicks the irq_work. Move that into
arena_defer_free(), which takes the arena_base, so that frees in another
kernel range go through the same worker. No functional change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index b9d5fb9cfa44..c9bb45127947 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -1136,6 +1136,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	return 0;
 }
 
+static void arena_defer_free(struct arena_base *base, struct llist_node *node)
+{
+	llist_add(node, &base->free_spans);
+	irq_work_queue(&base->free_irq);
+}
+
 static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt, bool sleepable)
 {
 	/* The first mmap() may be setting the user range right now */
@@ -1177,8 +1183,7 @@ static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt,
 
 	s->page_cnt = page_cnt;
 	s->uaddr = uaddr;
-	llist_add(&s->node, &arena->raw.free_spans);
-	irq_work_queue(&arena->raw.free_irq);
+	arena_defer_free(&arena->raw, &s->node);
 }
 
 /* Called when a program that uses BPF_REG_ARENA_SP is loaded */
-- 
2.53.1-Meta

