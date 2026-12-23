Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014245;
	b=X/zTKE/t235QSZWkaENr0vFowYadiqqFf8AQ6KwXqWeNZNK+0yoQtZIi6k/LnG/L0arA
	 /T8YK7ouCkWvTUQnzwq5Btm5Waq7ZDMxUbFj9Im8hScrWQsbLMb2gupcv8vHHpsuY9KhS
	 9RtQVfs+iVm9yYjPyM0BDf3Z99VyB6Z4y65vytjCJfhGUiaP9LS1bx7Nf5HkwSJ0pUlYU
	 8OHpYEbSzh2whgL4gYxpZpmd/LceT8N4stZ7h6L8DQpuha6w/GAD5WPSWonp44tQ3cft0
	 bczVUrxT/eXGHvol2/6UX6w40b9NMzHMafS9NRT8bYJYs5KloBz8T6z07sjZhnPtKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014245;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=z/BN38TFKXHabAcKiZs4SRdsqZagq6qbeEbpLEho6YA=;
	b=al82AKMa7sVPkXgAWgrqu2sKjv7vF8M7pUPfJy8hPzY99rSdCLYYrdTNVj7kdynP9GDQ
	 AQLMq2xNX9FSlkkVqnsSVWr9dzKRRjvpRsc28OdF+7L+kIFyztCQtpgvXzQLswhn1HxOG
	 rc9ZCPm0HaB/zzrOxKbommY4hpaddcWFIuPNKfpKnu4cz1WuzujvWWWZp9Kvefk9smK+/
	 iCO3u4CYk6sfjhsOVy8/pziT1uWtKOD8z4CctyCFIoj6Gqw7+JGuKSeOHhDVvNGQSp/Ql
	 96LnSGm1EvlU39JgMaNbxtCm6QBPkd+3trGaQQU38bQj/ldUq0rgnPOiKVuiKq/Aobw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95353606A31A;
	Wed, 23 Dec 2026 08:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95353606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAmDkgehStrBOVDAA--.50193S2;
	Wed, 23 Dec 2026 16:23:58 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wAXEZkahStr18AeAA--.45211S4;
	Wed, 23 Dec 2026 16:23:58 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v5 2/2] selftests/bpf: Test graph root teardown with a resilient spin lock
Date: Wed, 23 Dec 2026 16:23:53 +0800
Message-Id: <20261223082353.29507-3-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223082353.29507-1-m202672221@hust.edu.cn>
References: <20261223082353.29507-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMAmDkgehStrBOVDAA--.50193S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw1xuw4rJry7Gr4rXFW7twb_yoW8tr43pF
	yag34ayF1kJw42qFWxKay8Zw4fZa1vqrW5CrZ3Cw4UCrZ7X3s3X3WIkFyYvF98Jrs7Kw4Y
	vF4jgFy3Cr4UZFJanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmKb7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	WxJVW8Jr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1DMx
	kIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I
	3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxV
	WUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAF
	wI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcI
	k0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j
	6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUzZ2aDUUUU
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

Insert a refcounted node into both a list and an rbtree protected by a
resilient spin lock. Keep a reference to the node and drop the object
containing both roots.

Try to insert the node into another rbtree and list. If teardown left
either link owned by the old container, reinsertion fails.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN4SNHSNQ7E8.1Q1SW1CKDHLZS@gmail.com/
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 .../selftests/bpf/progs/refcounted_kptr.c     | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/refcounted_kptr.c b/tools/testing/selftests/bpf/progs/refcounted_kptr.c
index cae00f7..24551dd 100644
--- a/tools/testing/selftests/bpf/progs/refcounted_kptr.c
+++ b/tools/testing/selftests/bpf/progs/refcounted_kptr.c
@@ -757,6 +757,50 @@ int list_push_back_uninit_head(void *ctx)
 	return ret;
 }
 
+struct res_roots {
+	struct bpf_res_spin_lock lock;
+	struct bpf_rb_root root __contains(node_data, r);
+	struct bpf_list_head head __contains(node_data, l);
+};
+
+SEC("tc")
+__description("res_lock_roots_drop: drop of the roots unlinks the node")
+__success __retval(0)
+int res_lock_roots_drop(void *ctx)
+{
+	struct node_data *n, *m;
+	struct res_roots *o;
+	int err;
+
+	o = bpf_obj_new(typeof(*o));
+	if (!o)
+		return -1;
+	n = bpf_obj_new(typeof(*n));
+	if (!n) {
+		bpf_obj_drop(o);
+		return -2;
+	}
+
+	err = bpf_res_spin_lock(&o->lock);
+	if (!err) {
+		m = bpf_refcount_acquire(n);
+		err |= bpf_rbtree_add(&o->root, &m->r, less);
+		m = bpf_refcount_acquire(n);
+		err |= bpf_list_push_front(&o->head, &m->l);
+		bpf_res_spin_unlock(&o->lock);
+	}
+	bpf_obj_drop(o);
+
+	/* Both fail when the node is still owned by the roots in 'o' */
+	m = bpf_refcount_acquire(n);
+	bpf_spin_lock(&lock);
+	err |= bpf_rbtree_add(&root, &m->r, less);
+	err |= bpf_list_push_front(&head, &n->l);
+	bpf_spin_unlock(&lock);
+
+	return err;
+}
+
 SEC("?tc")
 __failure __msg("bpf_spin_lock at off=32 must be held for bpf_list_head")
 long list_del_without_lock_fail(void *ctx)

