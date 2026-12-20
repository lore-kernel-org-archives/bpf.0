Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727576;
	b=5FdMm8sB8Ulc92MtDVfc1/s4AStvuJIgnijEKdbwTAAjSy8b4FIJdT9WB2wkO4MSC8rN
	 u2wSBJ9cbfE+3/ffrqih6zLDLphyZ8eY0WMNrLD9AJqQBwqxzyfqlZR62supOBhh57Lj5
	 ovZWABDb9cV9NLnm228eIgYqkO5FiJBSV8wgY93OahLZQqR8NJNFKrLms4DIZOADx5D+A
	 Xrh7BvywUrddY7JURXOhEcBDavvOAr1pQywmFNeR5JSkUb60tXHQwfgLNCBC/vgi7fw4E
	 Qx0eTiNnk/bufS2EfDrYBDdDhonCxkq4xmsPfL1LEAiC3RJkFLX0waZAODBvm4XIOQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727576;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5+k9UYyJ5LpJkNkfzS7PRWQMmmNAoR9CFKnRAgRBcfc=;
	b=Ol7qPT2puGNcHGDkMUDvYN4jcm3mDrT1OPOk/tHIOusxREKm4ZtN6En6ep20dWzh1ZlY
	 /Gnc+5KY285rh0SAr1+Jd4sHo/n6JQtQFC/kZmYK/NvuyTYTtwWirP+O3FvUD/AdXMQsH
	 buKPaHpQ4CCBjC5+opGgNLMOUDPUxCc0wfLpRZVbjp2lOwZR8b2LtvN6DQ58utAl2qfhV
	 DLoDz/ogr0WG8FQk6XsYIWstGEERomMLokLTUO/2YUuwNa6gdr+Su146F0ZFH+vTJeKd+
	 119+xsMJdSqCfBKmscIC3uAGAHmI5YGAJolS0ObpTAcHyXy/hA3GYeJ4mdsspkA1dhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62786606A333;
	Sun, 20 Dec 2026 00:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62786606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMCGbkhSJSdr6pUrAA--.55634S2;
	Sun, 20 Dec 2026 08:46:10 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wB3f1dQJSdrXCsQAA--.14884S2;
	Sun, 20 Dec 2026 08:46:09 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v4 2/2] selftests/bpf: Test graph root teardown with a resilient spin lock
Date: Sun, 20 Dec 2026 08:46:08 +0800
Message-ID: <20261220004608.2581389-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219160616.2099464-1-m202672221@hust.edu.cn>
References: <20261219160616.2099464-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMCGbkhSJSdr6pUrAA--.55634S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw1xuw4rJry7Gr4rXFW7twb_yoW8tryDpF
	yagryayF18Jw47XayxGay8Zw4fZa1vqrW5CrZ5Cw1UCrZ7X3s3X3WIkFy5ZFn8Jrs7tw4Y
	vF4jgFy5ur4UZFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24V
	AvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l
	5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVWxJVW8Jr1lYx0E74AGY7
	Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY6r1j
	6r4UM4x0Y48IcxkI7VAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74
	AGY7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUryxRDUUUU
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
index cae00f7b0..24551dd9f 100644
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
-- 
2.34.1

