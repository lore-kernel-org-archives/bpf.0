Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591035;
	b=W3I6htd9dYf1me1f9lBEVATMkCRgJuT8T9TFmTgSd7GV93yT2hrECNUQHrjy0U1rjYgy
	 eRcVPW3EuLlAM2mEQgDzKg85DKhYhEcyvODpW8uJ0nlmhBH4u48y/NZQAu61Y+9pNudUv
	 pyfmDqNq6zYGZS36zmmIQq+2/o2xHQzWz6b+d2Zc1pEpdmGtpvXIcvpJGVnQG/4wTZ3Qv
	 tBdblC4/ZN5e14Eq+KEXSW9ni11731Eo0ToVDBes6Tgaz+vxF0FxUPZwzD0vfIi4OtY4l
	 NsRGWk5vvgTJ9ci4mHs0nFlMRj8Uy1z+pqZJbRKT+DHH6E/F9CXbn1cdIfFB696KXaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591035;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=f4ml23YtPahwzwdijciSg14mIulWhfiUlMoheBwLdcw=;
	b=LbiQwYqkLGDDlYB8RSIQkZeQGXaZv65ltt8pc0dtyvtMARcFidbGQ85NR+UDdeU9Ykh0
	 LBF7TcZcn/yfecLi2+gRr/0gCgDqdKSevBEeOx9Ouu5hyNdGAEvkQFbV0Pc6bG0WNCHvg
	 s41EbzZ8dhKz89/9Wnp35Am76ysNRTX8A7BbAzbz7g0JEW2BTHe9NJVOGblbom+24FAJV
	 L3BoYXB5JYmrJOai7xV9vXW/BC3qLfzXmYhS2KRhnd9s4LhKCMmbwaaBBZoXC/2sIob9s
	 n68d/x70fZy+ni76cLHZEZFoodoq6US82dX2sZ+eJ5hCdus0j581rKVWQ1RokD5eBVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ABD1606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABD1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBmTkjyDyVr2Q0gAA--.25890S2;
	Fri, 18 Dec 2026 18:50:26 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wBHREvvDyVroUwLAA--.14204S2;
	Fri, 18 Dec 2026 18:50:24 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	kpsingh@kernel.org,
	matt@bobrowski.net,
	shuah@kernel.org,
	Quan Sun <m202672221@hust.edu.cn>
Subject: [PATCH bpf-next v2] bpf, lsm: Mark nullable hook arguments in BTF
Date: Fri, 18 Dec 2026 18:50:20 +0800
Message-ID: <20261218105020.1436821-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBmTkjyDyVr2Q0gAA--.25890S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3XrWkWFWUAF17Jw13Xw4xJFb_yoW7ur4xpF
	s7G34qkr45CF4Yga18JF4ru3Waqa1v93y2yrWrW34Yy39FyF1kZr45Kr13ZryrCr4UCrZa
	vrsIgrySkw1xAaDanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQEb7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1DMx
	kIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I
	3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jhcTQUUUUU=
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

Several LSM hooks accept NULL arguments that BPF programs see as
non-null pointers. For example, the IPC control hooks receive no
kern_ipc_perm for informational commands. The verifier therefore
allows programs to access fields without checking the pointer first.

Override the weak BPF LSM stubs with the matching default return
values and mark optional arguments with __nullable. Cover the IPC
hooks together with the other hooks identified in review, including
task_kill and socket_getpeersec_dgram.

Add verifier tests for the IPC permission and task_kill credential
arguments. Both tests expect the verifier to reject unchecked access.

Fixes: 9d3fdea789c8 ("bpf: lsm: Provide attachment points for BPF LSM programs")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN8AQXU03UWP.2IW43LCQS3EMQ@gmail.com/
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
Changes in v2:
- Fold the other nullable arguments into the IPC fix, following
  Alexei Starovoitov's review diff, including his two verifier tests.
- v1: https://lore.kernel.org/bpf/51ae120f0b3cd8c20dbaaf02c9c384dc2afab6bc.1795627805.git.m202672221@hust.edu.cn/

 kernel/bpf/bpf_lsm_proto.c                    | 112 ++++++++++++++++++
 .../selftests/bpf/progs/verifier_lsm.c        |  23 ++++
 2 files changed, 135 insertions(+)

diff --git a/kernel/bpf/bpf_lsm_proto.c b/kernel/bpf/bpf_lsm_proto.c
index b81179ae2..03a8730eb 100644
--- a/kernel/bpf/bpf_lsm_proto.c
+++ b/kernel/bpf/bpf_lsm_proto.c
@@ -5,6 +5,7 @@
 
 #include <linux/fs.h>
 #include <linux/xattr.h>
+#include <linux/ipc.h>
 #include <linux/bpf_lsm.h>
 
 /*
@@ -32,3 +33,114 @@ noinline int bpf_lsm_inode_init_security(struct inode *inode, struct inode *dir,
 {
 	return -EOPNOTSUPP;
 }
+
+/* perm is NULL for IPC_INFO, SHM_INFO, SEM_INFO and MSG_INFO */
+noinline int bpf_lsm_shm_shmctl(struct kern_ipc_perm *perm__nullable, int cmd)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_sem_semctl(struct kern_ipc_perm *perm__nullable, int cmd)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_msg_queue_msgctl(struct kern_ipc_perm *perm__nullable,
+				      int cmd)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_task_kill(struct task_struct *p,
+			       struct kernel_siginfo *info__nullable, int sig,
+			       const struct cred *cred__nullable)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_quotactl(int cmds, int type, int id,
+			      const struct super_block *sb__nullable)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_settime(const struct timespec64 *ts__nullable,
+			     const struct timezone *tz__nullable)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_inode_init_security_anon(struct inode *inode,
+					      const struct qstr *name,
+					      const struct inode *context_inode__nullable)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_inode_set_acl(const struct mnt_idmap *idmap,
+				   struct dentry *dentry, const char *acl_name,
+				   struct posix_acl *kacl__nullable)
+{
+	return 0;
+}
+
+noinline void bpf_lsm_inode_post_set_acl(struct dentry *dentry, const char *acl_name,
+					 struct posix_acl *kacl__nullable)
+{
+}
+
+noinline int bpf_lsm_secid_to_secctx(u32 secid, struct lsm_context *cp__nullable)
+{
+	return -EOPNOTSUPP;
+}
+
+noinline int bpf_lsm_bpf_map_create(struct bpf_map *map, union bpf_attr *attr,
+				    struct bpf_token *token__nullable, bool kernel)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_bpf_prog_load(struct bpf_prog *prog, union bpf_attr *attr,
+				   struct bpf_token *token__nullable, bool kernel)
+{
+	return 0;
+}
+
+#ifdef CONFIG_SECURITY_NETWORK
+noinline int bpf_lsm_socket_getpeersec_dgram(struct socket *sock__nullable,
+					     struct sk_buff *skb__nullable,
+					     u32 *secid)
+{
+	return -ENOPROTOOPT;
+}
+#endif
+
+#ifdef CONFIG_SECURITY_NETWORK_XFRM
+noinline int bpf_lsm_xfrm_policy_clone_security(struct xfrm_sec_ctx *old_ctx__nullable,
+						struct xfrm_sec_ctx **new_ctx)
+{
+	return 0;
+}
+
+noinline void bpf_lsm_xfrm_policy_free_security(struct xfrm_sec_ctx *ctx__nullable)
+{
+}
+
+noinline int bpf_lsm_xfrm_policy_delete_security(struct xfrm_sec_ctx *ctx__nullable)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_xfrm_policy_lookup(struct xfrm_sec_ctx *ctx__nullable,
+					u32 fl_secid)
+{
+	return 0;
+}
+
+noinline int bpf_lsm_xfrm_state_alloc_acquire(struct xfrm_state *x,
+					      struct xfrm_sec_ctx *polsec__nullable,
+					      u32 secid)
+{
+	return 0;
+}
+#endif
diff --git a/tools/testing/selftests/bpf/progs/verifier_lsm.c b/tools/testing/selftests/bpf/progs/verifier_lsm.c
index 8fbf78622..7f925fb57 100644
--- a/tools/testing/selftests/bpf/progs/verifier_lsm.c
+++ b/tools/testing/selftests/bpf/progs/verifier_lsm.c
@@ -188,6 +188,29 @@ int BPF_PROG(null_check, struct file *file)
 	return 0;
 }
 
+SEC("lsm/shm_shmctl")
+__description("not null checking perm in bpf_lsm_shm_shmctl")
+__failure __msg("invalid mem access 'trusted_ptr_or_null_'")
+int BPF_PROG(shm_shmctl_perm, struct kern_ipc_perm *perm)
+{
+	int id = perm->id;
+
+	__sink(id);
+	return 0;
+}
+
+SEC("lsm/task_kill")
+__description("not null checking cred in bpf_lsm_task_kill")
+__failure __msg("invalid mem access 'trusted_ptr_or_null_'")
+int BPF_PROG(task_kill_cred, struct task_struct *p, struct kernel_siginfo *info,
+	     int sig, const struct cred *cred)
+{
+	__u32 uid = cred->uid.val;
+
+	__sink(uid);
+	return 0;
+}
+
 SEC("lsm_cgroup/file_open")
 __description("sleepable lsm_cgroup program is rejected")
 __failure __msg("Program of this type cannot be sleepable")

base-commit: b53684baf32aca21a7c67149cace1ce00fdf6933

