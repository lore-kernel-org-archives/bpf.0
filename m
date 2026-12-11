Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992514;
	b=wkvm/9GWoH2F22/arNS+00VSy/z5D1IlYwefknUvR2N27z2V13bOtpRcAE+/xkIzlfxg
	 +fFrFHVHkUUDeMXorDR4kbC9dIu4qju7qkC4iGP78U1HxeJKqB6u4EAAC0zWlXaB4rHJT
	 dN4FIYEAesa8VtJNmX7ix2I5PKfy+8tXccZlpbA7tMVU1IHvXVgciPTLxCTZeovz0aNZj
	 xRJdypOdNYvECSwBUEgvfYPlSPJasQBvFomVb7WFRvVnre1TglRPyNX/PWMvH0SaR8B8b
	 ReYhMQ1aCwFN1htoUK9IJvx45s7LG4/itHmuXjRYWDCJ2EHTc2z1pMXITx/dvx0ZZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q8IUC4LGyY1CkRJhlWI82RVwzaqYFrfeewHLAYVMq0o=;
	b=rTjfHoFbCZFzKuGqCEv9yOz0w7PFI3XV4q4HdR112OaA55+4QNd1ZLMQz5hPIOfeXIRR
	 95OThFllKybSr3FtYZ0oxRv5xyb8XtJoWoqFQvJHX3TX7MYW+HDJQq8mpbqNi5SvvKoyc
	 GGxlSKiioHmUCM7A9WxouIChG1ZSJDpvJtS3pkSgmWUqiD4ARztt77j7VBazKO6awLbix
	 gqLZKlVUY6nDwN7hmtQ6m2lFxfuStEOB50tlKF0gYRpRnx8WBlrrcf03hVZkyUizROQeL
	 DmT8TKod1qjEmWJwIxeZUwQW38XHookUuLobGCuXyGuQ2rp7iBziYJ4j7VOaz4+mftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=nNd4MeP+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733A8606A6AC
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733A8606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=nNd4MeP+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso251461f8f.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992513; x=1797597313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q8IUC4LGyY1CkRJhlWI82RVwzaqYFrfeewHLAYVMq0o=;
        b=nNd4MeP+BcD+xVCsw/rN7DNXKULDPfpJsDnnrpIXp6btRJnvEATz+Kfevdb5V7Eczp
         yp0G8JmeyOu0kdSJP9UDsQuaICW6W+ns3Y1PcGspaP6LzRACh+7+22RM9woWK7uYnLdU
         EdCBE4UuIuW4zgHSXnT2WcxE659knkAVCDMqAhwcY+QUhlbQLXDqL3xky4k2bp3rkDbd
         UI0kAaQxVomD6eDWRHjLaqZl/X1v1NAZpCciLcgoiMG6YC5mvj1/SYXdi9g4GwwqIt7W
         pypB+GhRLBcrk8RHdI1rWa88cgF4vxS0GeCzweaGPJsXEH7QHIQmBB7gVl3N/Jyytjc8
         i8iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992513; x=1797597313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q8IUC4LGyY1CkRJhlWI82RVwzaqYFrfeewHLAYVMq0o=;
        b=BBr1BinBD31WPhpAfsRQghhSKdkk4sWkS3G2vwGh4I6qjKPEIZqT8hyKQrkqBO8yP+
         RwhOBAgVbMWQ0IrVhLGLWhNqOtQ1h65AVNcOsLhaHg3687hp9CVUwmQY59FHJrtZZNdU
         Acc98e9Q1YXe7gstt2FwiOK+lLnnoSm/Id5v7fJUjnzhufH3ImICppCnZu3Q2TYMPDTt
         tZL1kQhAJ4ZBTCsCxm3US8dqoVp8wO0dEAOxu/AbW29HrLU+hTFaQ6qmVlImOHCntYue
         3lO+Ac7rYGU2bFuZ4Rso1flKbRjv+afP140Fywkiib6LEYjfNw5cUEsuuvPRT0BowLki
         Sn2g==
X-Gm-Message-State: AB4q+uGKdMIGKSywu3J//dV8Jv27478YE5F2twgRGImui1fNCjGSoF9u
	Kfj+9/lMkrue2t+ZQfvLG5tNa9F9FzVVuH/YWda+B2fHPHSgAtMj958LePp9m3Agn7jUTAFIkqJ
	ayI9PyKE=
X-Gm-Gg: AZFdTZdf3RmzYahktVkJ6RnkrAgjiobvDrsWiszbDEoZ1VVd9Zzc9rJPipY3Tgqh11f
	G/2cMuwvbrfP8+cI3VB7tgL9lRUrnEJU7WdKtf2z7/t2K0ZL+Antn25WBMQ2fekRVJJ1cxT45Qw
	9tDxPR5s2+sShZ9zPfn9vXAhHchXApRf1E0kD9Nec+cjLSAjI9MkUZLmksv2ffD49ujKaU1EnWf
	EiOZnTnUeE8nJOavCZOkRvfQBDEsu0OWGcPzzrHTezGauT1rZKH9Jz2cojmyt8U/+OqIkA9WyUl
	8G7/WA0o00mjG8ZNPvLEll58mN52bb6bTyLQr+VqGdrSMstJig8AK3XdnhiCPiix6ppmn40b7MN
	lPNKiRylHZDlLjgE6tK4wbs8N0SKQss9ZIPM8r30sR6kR3eEUkk7aQ764jt0LkvnkFMli2imAfw
	5olzDWHA6D+l1bextZlEKx8wlc6HBYMik8fZGVR+W4foAuG/fzwNm7TzDb8ixsdaRXefxiuxlM9
	qNrSZ2qBV9SiFJgw/vyyvo7VvgalqyfQ7IU+oED4Ls2AoWXpVVcZATookFK/CitBkyZbMs4fk4N
	t7qpIRpIMWJaysxNzVGZzk4SOd9irQNv5wZJ4hmte9lM/OsU+Lo=
X-Received: by 2002:a05:6000:2f83:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e33c8ba736mr4150773f8f.15.1796992512756;
        Fri, 11 Dec 2026 04:35:12 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e43ecda340sm491314f8f.35.2026.12.11.04.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:12 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 10/15] bpf: query XDP multi attachments
Date: Fri, 11 Dec 2026 14:30:39 +0200
Message-ID: <20261211123044.4037985-11-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

Report the programs of a device in execution order through
BPF_PROG_QUERY with BPF_XDP_INGRESS, in the same format as tcx and
netkit. query_flags selects the mode with XDP_FLAGS_SKB_MODE or
XDP_FLAGS_DRV_MODE.

The legacy program, if attached, is reported as the last entry with
BPF_XDP_LEGACY_PROG set in its program flags. Its link ID is the ID of
the BPF_XDP link that owns it, or zero for a netlink attachment.

A new link is visible to a query as soon as it is attached under RTNL,
but bpf_link_settle() only assigns its ID afterwards. Settle the link
before releasing RTNL, as tcx and netkit do, so a concurrent query
never reports an attached link with ID zero. This covers BPF_XDP links
as well, since the query reports the link ID of the legacy program.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - Replacing the legacy program does not change the revision. By
   design: the revision covers multi links only; documented.
 - put_user()/copy_to_user() under RTNL can stall on userfaultfd.
   Pre-existing: tcx and netkit queries do the same via
   bpf_mprog_query().
 - revision is written without checking a short attribute size. Same
   as the other mprog attach types (see 21c4b99b27f3): BPF_XDP_INGRESS
   is newer than query.revision, so no older caller exists.
 - bpf_xdp_prog_query() repeats the header and member loop of
   bpf_mprog_query(). Both give the same entries and -ENOSPC; the
   trailing legacy entry is XDP-only and kept out of bpf_mprog on
   purpose, after bpf_mprog_query_member() was factored out.
 - The revision restarts at one when the chain is recreated after its
   last attachment is removed, so an old expected_revision can match
   again. Same as tcx, which frees its entry and bundle when empty;
   documented in xdp-multi.rst.
 - The BPF_PROG_QUERY description in the UAPI header does not mention
   target_ifindex. Pre-existing: it does not cover tcx and netkit
   either, which also query by ifindex.

 include/linux/netdevice.h      |  2 +
 include/uapi/linux/bpf.h       |  4 ++
 kernel/bpf/syscall.c           |  7 +++-
 net/core/dev.c                 |  3 +-
 net/core/xdp_mprog.c           | 77 ++++++++++++++++++++++++++++++++++
 tools/include/uapi/linux/bpf.h |  4 ++
 6 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index ea1b74398de0..108687859681 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4446,6 +4446,8 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr);
 u8 dev_xdp_prog_count(struct net_device *dev);
 bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 57dfbe6ae691..284b65015acb 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -6785,6 +6785,10 @@ enum xdp_action {
 	XDP_NEXT,
 };
 
+enum {
+	BPF_XDP_LEGACY_PROG = (1U << 0),
+};
+
 /* user accessible metadata for XDP packet hook
  * new fields must be added to the end of this structure
  */
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 4cc601d1eb74..09983d92645d 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5031,7 +5031,8 @@ static int bpf_prog_query(const union bpf_attr *attr,
 		return -EPERM;
 	if (CHECK_ATTR(BPF_PROG_QUERY))
 		return -EINVAL;
-	if (attr->query.query_flags & ~BPF_F_QUERY_EFFECTIVE)
+	if (attr->query.attach_type != BPF_XDP_INGRESS &&
+	    attr->query.query_flags & ~BPF_F_QUERY_EFFECTIVE)
 		return -EINVAL;
 
 	switch (attr->query.attach_type) {
@@ -5082,6 +5083,10 @@ static int bpf_prog_query(const union bpf_attr *attr,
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
index 31d0fd57bec1..0aa0378835a8 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -11047,15 +11047,16 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 	else
 		err = dev_xdp_attach_link(dev, extack, link);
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
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
index b03f71574667..50165b146724 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -403,3 +403,80 @@ bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	xdp_mprog_free(dev, mode, chain);
 	return true;
 }
+
+static int xdp_mprog_query_legacy(const union bpf_attr *attr, u32 index,
+				  struct net_device *dev,
+				  enum bpf_xdp_mode mode)
+{
+	struct bpf_xdp_link *link = dev_xdp_link(dev, mode);
+
+	return bpf_mprog_query_member(attr, index, dev_xdp_prog(dev, mode),
+				      link ? &link->link : NULL,
+				      BPF_XDP_LEGACY_PROG);
+}
+
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr)
+{
+	struct net *net = current->nsproxy->net_ns;
+	u32 i = 0, count = 0, max_count;
+	const struct bpf_mprog_fp *fp;
+	struct bpf_mprog_cp *cp;
+	struct xdp_mprog *chain;
+	struct net_device *dev;
+	struct bpf_tuple tuple;
+	enum bpf_xdp_mode mode;
+	u64 revision = 1;
+	int err = 0;
+
+	if (attr->query.query_flags == XDP_FLAGS_SKB_MODE)
+		mode = XDP_MODE_SKB;
+	else if (attr->query.query_flags == XDP_FLAGS_DRV_MODE)
+		mode = XDP_MODE_DRV;
+	else
+		return -EINVAL;
+	if (attr->query.attach_flags)
+		return -EINVAL;
+
+	rtnl_lock();
+	dev = __dev_get_by_index(net, attr->query.target_ifindex);
+	if (!dev) {
+		err = -ENODEV;
+		goto out;
+	}
+
+	chain = dev_xdp_mprog(dev, mode);
+	if (chain) {
+		revision = bpf_mprog_revision(chain->entry);
+		count = bpf_mprog_total(chain->entry);
+	}
+	if (dev_xdp_prog(dev, mode))
+		count++;
+	if (put_user(0, &uattr->query.attach_flags) ||
+	    put_user(revision, &uattr->query.revision) ||
+	    put_user(count, &uattr->query.count)) {
+		err = -EFAULT;
+		goto out;
+	}
+	max_count = attr->query.count;
+	if (!max_count || !u64_to_user_ptr(attr->query.prog_ids) || !count)
+		goto out;
+
+	if (chain) {
+		bpf_mprog_foreach_tuple(chain->entry, fp, cp, tuple) {
+			if (i == max_count)
+				break;
+			err = bpf_mprog_query_member(attr, i++, tuple.prog,
+						     tuple.link, 0);
+			if (err)
+				goto out;
+		}
+	}
+	if (i < count && i < max_count)
+		err = xdp_mprog_query_legacy(attr, i++, dev, mode);
+	if (!err && i < count)
+		err = -ENOSPC;
+out:
+	rtnl_unlock();
+	return err;
+}
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 57dfbe6ae691..284b65015acb 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -6785,6 +6785,10 @@ enum xdp_action {
 	XDP_NEXT,
 };
 
+enum {
+	BPF_XDP_LEGACY_PROG = (1U << 0),
+};
+
 /* user accessible metadata for XDP packet hook
  * new fields must be added to the end of this structure
  */
-- 
2.47.3

