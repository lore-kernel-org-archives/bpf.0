Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024272;
	b=sSYloYtjhsJJwzr+tn1+R/qWYtG/OMnGBzXXp3f18LAu4iXip7IsYsuolQRy3wiAw4sp
	 /l1YcIZjRx1jAcoTO0ule4muZb+TNwFKQmwF+2JdvuE1fzIxzIgVMcrMFnecLVac03ckF
	 +Yj7CpZPylic7EpSYvkUDeTTTAQ+QeOrRbB9m3ewtgzvnFYfCz0uGcXCngEzYWaWlS3GQ
	 6GpNl6VBOhUUHK7E03M290BZP3A6wcUKKT+e7DUfYoRb786nuHSdoshGRbJVEHxhSeLEa
	 We0EU3T1akrvqBa8WoKYvfzPtj3fHz+rnnRgZOxHNeL7kZa5zTe0BHJNXCxy6nx719Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=wYUkmxAjkrAk6deY3Kjdwq1di+tv0f/BVwtmb2Ka05s=;
	b=NOZTNfkXI7OU2EmIwh6WZkqePFv98TQ26G1PBAfRCiZIXFVAlNkCj0MLgGdMOpM1Btpi
	 3g42k+elx15/jvxDIJvPvIAzzq9sO+FVIEzhSiSOY5sec1FFf/E0ZNz6cnNe8iTOsnG60
	 q6j/xqtOdGWMFkwN65fKj4FHxyXOPOlMAeWXX4gqFrdCP29EB7rYZ4k13eyGr46mn7PIP
	 650SYDAqUxsycBAt/AmEwNtBh7WotO86X8Nsqp38q/WfUVqq10tS3cVhSI8BoB85ybxFg
	 acpRpqDmigGSU+C2X33BorejX1HxiNGYvmjiE+GUGRcwrzXv5Lda/bOtf+P0tmjBv0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m06hrePN;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C2C606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m06hrePN
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f037541aefso514240e0c.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797024270; x=1797629070; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wYUkmxAjkrAk6deY3Kjdwq1di+tv0f/BVwtmb2Ka05s=;
        b=m06hrePNKs3nXHnUhJSFfhFp/nOdRpHPnzUeSJhaBkmiFRVMr6gOth2JoEntdmJz94
         7zeErH1UIEF0fIU/06GkIfC3nCbl62YtMO52MJYWh7o5+2eJS/edgUNlAFA/CeZ7t8BR
         9BVpN98f+uOE6V5ZZZ0b/RDJMCKxgzyJHRktFwB7BgzmMGfWw1vDRdK7uBACBUL5VlYz
         jgfVJjJlqmum1jdLx5ZBPPmKXF0aq3qF0MmEb5v74pJexplKfmdHfzR04qrDQq7vP6bR
         jg6pZ0yL5r+FqyIUirfaqo6sSD6orpUmVmZ//X/gj6iuPeTeoqC448lBFe4fmWKLvKKX
         H4VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024270; x=1797629070;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYUkmxAjkrAk6deY3Kjdwq1di+tv0f/BVwtmb2Ka05s=;
        b=elGN2Zrlj/NgUmeDRTiRERFm/4KYy71UpkEbUkTSuFkudSN/B/V6ANWYh00wAN83Nm
         9iv4nUpjE4ub2SGXPMSuvor7LaTOi49d/1YaUrXTbbrcXhouce319bXug5ECBDO6IWs+
         RHQhBW70hlsyhBbUcCgyMwpTDgt+moYZi6Wk+v4hagS15ybCOWyLfxKmChLMg1J4FIgb
         JHcLgo3UERwaHaWtFEfeuX2GuVU7+OKkVDFm9/JT77OR+Cw+pmJi5Vpe6w6Q/WIAwFxn
         EVKsshdwqJ61UsFSxIj8DO37uWS/sjLJkGBM4MN03fzlCTlPESivVGiFKUUZZw6YoYym
         NmwA==
X-Forwarded-Encrypted: i=1; AL+hErFx3dzSEZ9dvSEn2ZbtRG9iKQ66zLwnXi3CQWQuU3PsJPpw2oAbzgXxRXzsr0SmXgvEXBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/YthvAJSt3VxgE0dJ2H0pxNRiHJtVsRTC06Gg8B8gK0Wvack7
	rqhj4yUFamN1ogQxYpgE9AD1CS7Z35Y8zHI3Mq/a8Oj7Nvf66xvzIE1P
X-Gm-Gg: AZFdTZfisuJ10rLU9BIQFM3t/8zISyBHXqf7Hr+e01MDg0vzHFI8curf3tmOboYitYR
	iFmfaPtwNbsfcrn4huTZf4H3DL+dhcRKwb7h9hDtO8IzbKSR4WnVHdC4f2N+tMzRg2+mfCxy3Ny
	0TRo0V4+mfSvA/M4tP4/11PIR0znJhZo2HJ9qLR2bAby6/Am60Yh92gjgW+YTIaHJD7Jjq6tHZh
	XAzy2FoHtC5z3LaWdLkvYuPJpUU482fH69MWRQcqNP2GuaS1T/OyvjfxK4ym4dXgbsgz5BWTF0C
	J1WWAnp3HqbnE8r/siuBseqf8vmil1wu4V6WWpATXqe9f3bnjDFvO6U0rS6rfA2xzRlm52b3W7+
	gXI4i29oD1UjbW4/BMMGp9IyyB9qFBJLPzGl47K3aHcpC85T8s6bCsaQu5R83L0d76nPf7tkNk/
	NJ0sL41G4XmQP4t6RlZFIjBBM1YmUt+lzS94Zxp4L/QjD2NB3c/SDBL1QA4EwY6eES414HvAITO
	G6+YoRHq+/UCocQZSuOVhXlH26ITSw6EgXEPXtKghWcByTxQNWJNlhi0mgLAYXl8PDOqzfQM9zd
	GP59oOHBSFRgL4x3ky3g93H6zDjY/M0F1RBKq1ect9PB99aSYOFn1jpE5+57H13ia+CSAT0NEyT
	lAfQYeobOhMVMN52PFIaUUxXnM9xIRhfZsw==
X-Received: by 2002:a05:6122:1794:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f0675ec2e2mr3340003e0c.11.1797024270072;
        Fri, 11 Dec 2026 13:24:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c2e739esm259433e0c.0.2026.12.11.13.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:24:29 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:24:27 -0800
Message-Id: <DNI7XRXJC8DD.1YDP0NO26JNQQ@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 00/15] bpf, xdp: multi-program XDP attachment
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> 7. A JIT-generated direct-call image, built in kernel/bpf/mprog.c.
>    Calling every member indirectly costs a retpoline or an IBT/FineIBT
>    check per program. The image calls the members directly and stops

>   programs   C loop   direct-call image
>          1   17.7 ns             9.6 ns
>          2   30.0 ns            13.4 ns
>          4   65.2 ns            21.3 ns
>          6   95.1 ns            30.3 ns
>
> A single legacy program without the wrapper costs 3.3 ns, unchanged by

multi-prog xdp prog is a neat way to implement mprog,
but do we really need an image? can you benchmark diff below?
It's a loop over progs, but it's simpler and maybe perf is similar?

XDP has the dispatcher for direct calls. The C loop uses it already:

  act = __bpf_prog_run(snapshot->progs[i], ctx, BPF_DISPATCHER_FUNC(xdp));

But nothing calls bpf_prog_change_xdp(NULL, member).
So every member misses in the dispatcher and takes the retpoline.
The cost of one prog, from your numbers:

  call                          ns per prog
  ----------------------------  ------------------------
  dispatcher miss (C loop)      (95.1 - 17.7) / 5 = 15.5
  image                         (30.3 -  9.6) / 5 =  4.1
  dispatcher hit (legacy prog)                       3.3

Also every device takes two dispatcher slots: the wrapper and the image.
BPF_DISPATCHER_MAX is 48, so one prog on 24 veths fills the dispatcher.
Today that takes one slot. With the diff below it takes two.

Lets add the members to the dispatcher.
Then the wrapper can walk bpf_mprog_entry like tcx_run() does.
No need for patches 4 and 5 and the snapshots.

These can go too:

  what                          why
  ----------------------------  -------------------------------------
  BPF_XDP_LEGACY_PROG, patch 9  rtnetlink reports the legacy prog,
                                and the revision doesn't cover it
  mode in query_flags           native and generic exclude each other
  CAP_NET_ADMIN at attach       BPF_XDP and tcx links don't check it

The diff is instead of patches 1, 2 and 4-10.
It lacks your rtnetlink, tracepoint and tools/ hunks.
Patches 3 and 11 apply on top. 13 and 14 need the simpler query.
It builds, but I didn't boot it.

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 76fa36f..b470027 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1028,6 +1028,7 @@ enum bpf_xdp_mode {
 struct bpf_xdp_entity {
 	struct bpf_prog *prog;
 	struct bpf_xdp_link *link;
+	struct xdp_mprog *mprog;
 };
 
 struct netdev_bpf {
@@ -4444,6 +4445,7 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
+int bpf_xdp_prog_query(const union bpf_attr *attr, union bpf_attr __user *uattr);
 u8 dev_xdp_prog_count(struct net_device *dev);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 4cc342c..428dc4d 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -1212,6 +1212,7 @@ enum bpf_attach_type {
 	BPF_TRACE_FENTRY_MULTI,
 	BPF_TRACE_FEXIT_MULTI,
 	BPF_TRACE_FSESSION_MULTI,
+	BPF_XDP_INGRESS,
 	__MAX_BPF_ATTACH_TYPE
 };
 
@@ -1973,6 +1974,14 @@ union bpf_attr {
 				};
 				__u64		expected_revision;
 			} netkit;
+			struct {
+				union {
+					__u32	relative_fd;
+					__u32	relative_id;
+				};
+				__u32		mode;
+				__u64		expected_revision;
+			} xdp;
 			struct {
 				union {
 					__u32	relative_fd;
@@ -6771,6 +6780,7 @@ enum xdp_action {
 	XDP_PASS,
 	XDP_TX,
 	XDP_REDIRECT,
+	XDP_NEXT,
 };
 
 /* user accessible metadata for XDP packet hook
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c..5838b40 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4764,6 +4764,7 @@ attach_type_to_prog_type(enum bpf_attach_type attach_type)
 	case BPF_SK_LOOKUP:
 		return BPF_PROG_TYPE_SK_LOOKUP;
 	case BPF_XDP:
+	case BPF_XDP_INGRESS:
 		return BPF_PROG_TYPE_XDP;
 	case BPF_LSM_CGROUP:
 		return BPF_PROG_TYPE_LSM;
@@ -5079,6 +5080,10 @@ static int bpf_prog_query(const union bpf_attr *attr,
 	case BPF_NETKIT_PRIMARY:
 	case BPF_NETKIT_PEER:
 		return netkit_prog_query(attr, uattr);
+#ifdef CONFIG_NET
+	case BPF_XDP_INGRESS:
+		return bpf_xdp_prog_query(attr, uattr);
+#endif
 	default:
 		return -EINVAL;
 	}
diff --git a/net/core/dev.c b/net/core/dev.c
index 161f7c1..7ebdaeb 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10523,13 +10523,30 @@ static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
 	return dev->xdp_state[mode].prog;
 }
 
+/* BPF_XDP_INGRESS links */
+struct xdp_mprog {
+	struct bpf_mprog_entry __rcu *entry;
+	struct bpf_prog __rcu *legacy;
+	struct bpf_prog *wrapper;
+	struct bpf_mprog_bundle bundle;
+	struct rcu_head rcu;
+};
+
+static struct bpf_prog *dev_xdp_installed(struct net_device *dev,
+					  enum bpf_xdp_mode mode)
+{
+	struct xdp_mprog *mp = dev->xdp_state[mode].mprog;
+
+	return mp ? mp->wrapper : dev_xdp_prog(dev, mode);
+}
+
 u8 dev_xdp_prog_count(struct net_device *dev)
 {
 	u8 count = 0;
 	int i;
 
 	for (i = 0; i < __MAX_XDP_MODE; i++)
-		if (dev->xdp_state[i].prog || dev->xdp_state[i].link)
+		if (dev_xdp_installed(dev, i))
 			count++;
 	return count;
 }
@@ -10542,7 +10559,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev)
 	int i;
 
 	for (i = 0; i < __MAX_XDP_MODE; i++) {
-		prog = dev_xdp_prog(dev, i);
+		prog = dev_xdp_installed(dev, i);
 		if (prog && !prog->aux->xdp_has_frags)
 			count++;
 	}
@@ -10592,13 +10609,9 @@ static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
 	dev->xdp_state[mode].prog = prog;
 }
 
-static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
-			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
-			   u32 flags, struct bpf_prog *prog)
+static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+			    struct netlink_ext_ack *extack, struct bpf_prog *prog)
 {
-	struct netdev_bpf xdp;
-	int err;
-
 	netdev_assert_locked_ops_compat(dev);
 
 	if (prog) {
@@ -10606,7 +10619,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 					       ? XDP_MODE_DRV : XDP_MODE_SKB;
 		bool offload = mode == XDP_MODE_HW;
 
-		if (!offload && dev_xdp_prog(dev, other_mode)) {
+		if (!offload && dev_xdp_installed(dev, other_mode)) {
 			NL_SET_ERR_MSG(extack, "Native and generic XDP can't be active at the same time");
 			return -EEXIST;
 		}
@@ -10643,6 +10656,16 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 		return -EBUSY;
 	}
 
+	return 0;
+}
+
+static int dev_xdp_setup(struct net_device *dev, enum bpf_xdp_mode mode,
+			 bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+			 u32 flags, struct bpf_prog *prog)
+{
+	struct netdev_bpf xdp;
+	int err;
+
 	memset(&xdp, 0, sizeof(xdp));
 	xdp.command = mode == XDP_MODE_HW ? XDP_SETUP_PROG_HW : XDP_SETUP_PROG;
 	xdp.extack = extack;
@@ -10658,18 +10681,256 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 	if (prog)
 		bpf_prog_inc(prog);
 	err = bpf_op(dev, &xdp);
-	if (err) {
-		if (prog)
-			bpf_prog_put(prog);
-		return err;
+	if (err && prog)
+		bpf_prog_put(prog);
+	return err;
+}
+
+/* A wrapper has a pointer to struct xdp_mprog in place of insns. */
+static struct xdp_mprog __rcu **xdp_wrapper_mprog(const struct bpf_insn *insns)
+{
+	return PTR_ALIGN((void *)insns, sizeof(void *));
+}
+
+static unsigned int xdp_mprog_run(const void *ctx, const struct bpf_insn *insns)
+{
+	const struct bpf_mprog_entry *entry;
+	const struct bpf_mprog_fp *fp;
+	const struct bpf_prog *prog;
+	const struct xdp_mprog *mp;
+	u32 act;
+
+	mp = rcu_dereference_check(*xdp_wrapper_mprog(insns), rcu_read_lock_bh_held());
+	if (unlikely(!mp))
+		return XDP_PASS;
+	entry = rcu_dereference_check(mp->entry, rcu_read_lock_bh_held());
+	bpf_mprog_foreach_prog(entry, fp, prog) {
+		act = __bpf_prog_run(prog, ctx, BPF_DISPATCHER_FUNC(xdp));
+		if (act != XDP_NEXT)
+			return act;
 	}
+	prog = rcu_dereference_check(mp->legacy, rcu_read_lock_bh_held());
+	return prog ? __bpf_prog_run(prog, ctx, BPF_DISPATCHER_FUNC(xdp)) : XDP_PASS;
+}
+
+/* One slot in the dispatcher for all wrappers. */
+static struct bpf_prog_aux xdp_wrapper_aux = { .refcnt = ATOMIC64_INIT(1) };
+static struct bpf_prog xdp_wrapper_slot = { .bpf_func = xdp_mprog_run, .aux = &xdp_wrapper_aux };
+
+static void xdp_wrapper_put(struct bpf_prog *wrapper)
+{
+	synchronize_net();
+	/* a driver can still hold the wrapper */
+	RCU_INIT_POINTER(*xdp_wrapper_mprog(wrapper->insnsi), NULL);
+	bpf_prog_change_xdp(&xdp_wrapper_slot, NULL);
+	bpf_prog_put(wrapper);
+}
 
-	if (mode != XDP_MODE_HW)
+/* Install a wrapper that can run prog. It has frags only if all progs do. */
+static int xdp_mprog_wrap(struct net_device *dev, enum bpf_xdp_mode mode,
+			  struct netlink_ext_ack *extack, struct xdp_mprog *mp,
+			  struct bpf_prog *prog)
+{
+	struct bpf_prog *wrapper, *cur = dev_xdp_installed(dev, mode);
+	bool frags = prog->aux->xdp_has_frags && (!cur || cur->aux->xdp_has_frags);
+	int err;
+
+	if (mp->wrapper && mp->wrapper->aux->xdp_has_frags == frags)
+		return 0;
+
+	wrapper = bpf_prog_alloc_no_stats(bpf_prog_size(2), 0);
+	if (!wrapper)
+		return -ENOMEM;
+	atomic64_set(&wrapper->aux->refcnt, 1);
+	wrapper->type = BPF_PROG_TYPE_XDP;
+	wrapper->bpf_func = xdp_mprog_run;
+	wrapper->aux->xdp_has_frags = frags;
+	rcu_assign_pointer(*xdp_wrapper_mprog(wrapper->insnsi), mp);
+	bpf_prog_change_xdp(NULL, &xdp_wrapper_slot);
+
+	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack, 0, wrapper);
+	if (!err)
+		swap(mp->wrapper, wrapper);
+	if (wrapper)
+		xdp_wrapper_put(wrapper);
+	return err;
+}
+
+static int dev_xdp_prepare(struct net_device *dev, enum bpf_xdp_mode mode,
+			   struct netlink_ext_ack *extack, struct bpf_prog *prog)
+{
+	struct xdp_mprog *mp = dev->xdp_state[mode].mprog;
+	int err = dev_xdp_validate(dev, mode, extack, prog);
+
+	if (!err && mp && prog)
+		err = xdp_mprog_wrap(dev, mode, extack, mp, prog);
+	return err;
+}
+
+static struct bpf_xdp_link *xdp_mprog_first(struct xdp_mprog *mp)
+{
+	if (!IS_ENABLED(CONFIG_BPF_SYSCALL) || !mp || !mp->bundle.count)
+		return NULL;
+	return container_of(mp->bundle.cp_items[0].link, struct bpf_xdp_link, link);
+}
+
+static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
+			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+			   u32 flags, struct bpf_prog *prog)
+{
+	struct xdp_mprog *mp = dev->xdp_state[mode].mprog;
+	int err;
+
+	err = dev_xdp_prepare(dev, mode, extack, prog);
+	if (err)
+		return err;
+
+	if (xdp_mprog_first(mp)) {
+		rcu_assign_pointer(mp->legacy, prog);
+	} else {
+		err = dev_xdp_setup(dev, mode, bpf_op, extack, flags, prog);
+		/* After an error keep the wrapper only to run the legacy prog. */
+		if (mp && (!err || !prog)) {
+			dev->xdp_state[mode].mprog = NULL;
+			xdp_wrapper_put(mp->wrapper);
+			kfree_rcu(mp, rcu);
+		}
+	}
+	if (!err && mode != XDP_MODE_HW)
 		bpf_prog_change_xdp(dev_xdp_prog(dev, mode), prog);
 
+	return err;
+}
+
+static struct xdp_mprog *xdp_mprog_alloc(struct bpf_prog *legacy)
+{
+	struct xdp_mprog *mp = kzalloc_obj(*mp);
+
+	if (!mp)
+		return NULL;
+	bpf_mprog_bundle_init(&mp->bundle);
+	RCU_INIT_POINTER(mp->entry, &mp->bundle.a);
+	RCU_INIT_POINTER(mp->legacy, legacy);
+	return mp;
+}
+
+static void xdp_mprog_commit(struct xdp_mprog *mp, struct bpf_mprog_entry *entry,
+			     struct bpf_prog *old_prog, struct bpf_prog *new_prog)
+{
+	rcu_assign_pointer(mp->entry, entry);
+	bpf_mprog_defer_sync(entry);
+	bpf_mprog_commit(entry);
+	bpf_prog_change_xdp(old_prog, new_prog);
+}
+
+static int dev_xdp_check_upper(struct net_device *dev, struct netlink_ext_ack *extack)
+{
+	struct net_device *upper;
+	struct list_head *iter;
+
+	/* don't allow if an upper device already has a program */
+	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
+		if (dev_xdp_prog_count(upper) > 0) {
+			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
+			return -EEXIST;
+		}
+	}
 	return 0;
 }
 
+static int xdp_mprog_attach(struct net_device *dev, struct netlink_ext_ack *extack,
+			    struct bpf_xdp_link *link, const union bpf_attr *attr)
+{
+	struct bpf_prog *prog = link->link.prog;
+	u32 flags = attr->link_create.flags;
+	struct bpf_mprog_entry *entry;
+	enum bpf_xdp_mode mode;
+	struct xdp_mprog *mp;
+	int err;
+
+	link->flags = attr->link_create.xdp.mode;
+	if ((link->flags != XDP_FLAGS_SKB_MODE && link->flags != XDP_FLAGS_DRV_MODE) ||
+	    flags & ~(BPF_F_BEFORE | BPF_F_AFTER | BPF_F_ID | BPF_F_LINK))
+		return -EINVAL;
+	mode = dev_xdp_mode(dev, link->flags);
+	if (!dev_xdp_bpf_op(dev, mode))
+		return -EOPNOTSUPP;
+	err = dev_xdp_check_upper(dev, extack) ?: dev_xdp_prepare(dev, mode, extack, prog);
+	if (err)
+		return err;
+
+	mp = dev->xdp_state[mode].mprog ?: xdp_mprog_alloc(dev_xdp_prog(dev, mode));
+	if (!mp)
+		return -ENOMEM;
+	err = bpf_mprog_attach(rtnl_dereference(mp->entry), &entry, prog, &link->link,
+			       NULL, flags, attr->link_create.xdp.relative_fd,
+			       attr->link_create.xdp.expected_revision);
+	if (!mp->wrapper) {
+		err = err ?: xdp_mprog_wrap(dev, mode, extack, mp, prog);
+		if (err) {
+			kfree_rcu(mp, rcu);
+			return err;
+		}
+		dev->xdp_state[mode].mprog = mp;
+	}
+	if (!err)
+		xdp_mprog_commit(mp, entry, NULL, prog);
+	return err;
+}
+
+static int xdp_mprog_replace(struct net_device *dev, enum bpf_xdp_mode mode,
+			     struct bpf_link *link, struct bpf_prog *prog)
+{
+	struct xdp_mprog *mp = dev->xdp_state[mode].mprog;
+	struct bpf_mprog_entry *entry;
+	int err;
+
+	err = dev_xdp_prepare(dev, mode, NULL, prog) ?:
+	      bpf_mprog_attach(rtnl_dereference(mp->entry), &entry, prog, link,
+			       link->prog, BPF_F_REPLACE, 0, 0);
+	if (!err)
+		xdp_mprog_commit(mp, entry, link->prog, prog);
+	return err;
+}
+
+static int xdp_mprog_detach(struct net_device *dev, enum bpf_xdp_mode mode,
+			    struct bpf_link *link)
+{
+	struct xdp_mprog *mp = dev->xdp_state[mode].mprog;
+	struct bpf_mprog_entry *entry;
+	int err;
+
+	err = bpf_mprog_detach(rtnl_dereference(mp->entry), &entry, link->prog, link, 0, 0, 0);
+	if (err)
+		return err;
+	xdp_mprog_commit(mp, entry, link->prog, NULL);
+	if (bpf_mprog_total(entry))
+		return 0;
+
+	/* That was the last link. Give the legacy prog back to the driver. */
+	return dev_xdp_install(dev, mode, dev_xdp_bpf_op(dev, mode), NULL, 0,
+			       dev_xdp_prog(dev, mode));
+}
+
+#ifdef CONFIG_BPF_SYSCALL
+int bpf_xdp_prog_query(const union bpf_attr *attr, union bpf_attr __user *uattr)
+{
+	struct net_device *dev;
+	struct xdp_mprog *mp;
+	int err = -ENODEV;
+
+	rtnl_lock();
+	dev = __dev_get_by_index(current->nsproxy->net_ns, attr->query.target_ifindex);
+	if (dev) {
+		/* native and generic XDP can't be active at the same time */
+		mp = dev->xdp_state[XDP_MODE_DRV].mprog ?: dev->xdp_state[XDP_MODE_SKB].mprog;
+		err = bpf_mprog_query(attr, uattr, mp ? rtnl_dereference(mp->entry) : NULL);
+	}
+	rtnl_unlock();
+	return err;
+}
+#endif
+
 static void dev_xdp_uninstall(struct net_device *dev)
 {
 	struct bpf_xdp_link *link;
@@ -10699,6 +10960,13 @@ static void dev_xdp_uninstall(struct net_device *dev)
 
 		dev_xdp_set_link(dev, mode, NULL);
 	}
+
+	for (mode = XDP_MODE_SKB; mode < __MAX_XDP_MODE; mode++) {
+		while ((link = xdp_mprog_first(dev->xdp_state[mode].mprog))) {
+			WARN_ON(xdp_mprog_detach(dev, mode, &link->link));
+			link->dev = NULL;
+		}
+	}
 }
 
 static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack,
@@ -10707,8 +10975,6 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 {
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
-	struct net_device *upper;
-	struct list_head *iter;
 	enum bpf_xdp_mode mode;
 	bpf_op_t bpf_op;
 	int err;
@@ -10747,13 +11013,9 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 		return -EBUSY;
 	}
 
-	/* don't allow if an upper device already has a program */
-	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
-		if (dev_xdp_prog_count(upper) > 0) {
-			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
-			return -EEXIST;
-		}
-	}
+	err = dev_xdp_check_upper(dev, extack);
+	if (err)
+		return err;
 
 	cur_prog = dev_xdp_prog(dev, mode);
 	/* can't replace attached prog with link */
@@ -10817,6 +11079,8 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	ASSERT_RTNL();
 
 	mode = dev_xdp_mode(dev, link->flags);
+	if (link->link.attach_type == BPF_XDP_INGRESS)
+		return xdp_mprog_detach(dev, mode, &link->link);
 	if (dev_xdp_link(dev, mode) != link)
 		return -EINVAL;
 
@@ -10923,8 +11187,11 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 	netdev_lock_ops(xdp_link->dev);
 	mode = dev_xdp_mode(xdp_link->dev, xdp_link->flags);
 	bpf_op = dev_xdp_bpf_op(xdp_link->dev, mode);
-	err = dev_xdp_install(xdp_link->dev, mode, bpf_op, NULL,
-			      xdp_link->flags, new_prog);
+	if (link->attach_type == BPF_XDP_INGRESS)
+		err = xdp_mprog_replace(xdp_link->dev, mode, link, new_prog);
+	else
+		err = dev_xdp_install(xdp_link->dev, mode, bpf_op, NULL,
+				      xdp_link->flags, new_prog);
 	if (!err)
 		old_prog = xchg(&link->prog, new_prog);
 	netdev_unlock_ops(xdp_link->dev);
@@ -10982,17 +11249,21 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 	}
 
 	netdev_lock_ops(dev);
-	err = dev_xdp_attach_link(dev, extack, link);
+	if (link->link.attach_type == BPF_XDP_INGRESS)
+		err = xdp_mprog_attach(dev, extack, link, attr);
+	else
+		err = dev_xdp_attach_link(dev, extack, link);
 	netdev_unlock_ops(dev);
-	rtnl_unlock();
 
 	if (err) {
+		rtnl_unlock();
 		link->dev = NULL;
 		bpf_link_cleanup(&link_primer);
 		goto out_put_dev;
 	}
 
 	fd = bpf_link_settle(&link_primer);
+	rtnl_unlock();
 	/* link itself doesn't hold dev's refcnt to not complicate shutdown */
 	dev_put(dev);
 	return fd;

pw-bot: cr
