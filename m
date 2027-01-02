Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906422;
	b=5G+ZLMPmGmXEhi8ODqMc5Um+8KEzplLVMX9QzDCZHhTIh84FToKbLiJPwmgrVjvftsPf
	 8h1YWFBwVQs5TyPMTN8FFmJKR6iJKjFEYVJo1DESdFN1UxvhIDnpJlw6L7BOt3YwjguPD
	 MvCPLlcONi+FX87vzuioUXMeVzYaL72UO36SmSHO6hLurZUgzJtIXbhcMgfa6PvaoYG0d
	 9kgKSZy+k0s8q4HQxMRIIteCXHCXwKbJD6OteIItX+FVnmJrg4Ndv0zjGqBwLGiBYTgjB
	 JVH7L/iF2YdXxdvYESaNwFrRpCaj1j4URdX2P3kEquKNxEL98ZihuTrkaI/3n35anfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QHM96KTnOV7V/PIJNoqPEuY+1HTjdpk9otKQidqHch0=;
	b=o7z9kL7PYEhZ1p0vksjIHcctRhjG2hjpFpLrRQar8pATJ/kTW5WGEB5QwEEKnaGX4Axj
	 jX1s+AVzpX07d16zgEajBtAbgnPZgDalBbeAC9+h7ZcL+jBclxbkuSj7ACCNxSqxtFUEf
	 /JgTDbc3ZyXcgWZ6m0WS1x+JyiMAqAcdWGeRygL6E0TYSHnS4LLwWlBd7Rh7foWZkNfTq
	 nKqR04q089tLWpqK4efv/Vbt+KpTbUosNWs5C3bxhnonXAzydW+zQp/CiesKPfcaqqwD6
	 gEVZ9RFn2XoWZAOeQrajoJXKgty+K1OL1YUyWBn18gA6hD0qq30vE2ElswcAO1a5EjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0RDJr/Xu";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA21F606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 16:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA21F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RDJr/Xu
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so4273733a91.0
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 08:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798906421; x=1799511221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QHM96KTnOV7V/PIJNoqPEuY+1HTjdpk9otKQidqHch0=;
        b=0RDJr/XuFv7mJba9BPpWDonSmftkLAKdS4V08NMn52yDSmmGxFyxZ7V7NxcjQD/oVp
         zLOfjfBCUWprISh1pRgvQElrxlrs8ABfgsZ8cOdSbQdsjcFmTD7IAk9hJHz04LzCuQ/c
         bvW91ID/LCbkbUln17tqdebL0vUZiNvpAVInSpt/CiXp1oqVohQf2QeNMzaeecwGWOTn
         1WhFnDlx0vdn29nvsSf/9RLZqiS9F8uIHuokGH9svJyP7rnbe8/nKjN60C1rpAtiMwoj
         zn2zFz+S5qdFWuxIAQDb0NzSmvlKZkcPmVDMnhXBXnrZMdimD72UWdeJvmP0OOVn6Ip5
         DBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798906421; x=1799511221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QHM96KTnOV7V/PIJNoqPEuY+1HTjdpk9otKQidqHch0=;
        b=I3MN/vAobko8H410O8AdytsuN7HOEMqctXZxAL+f4kB8kk1Ki7eQes4DribRq6o2U+
         hvVS5SHTSbnXM0n/7ubTmNHBbMGVHpiDVPzXeDyPPJO5AtA0rg6x2KoRTB2TWiHjurlW
         r8ebKD4AvG50yCSEhkLAHpfLDqOyz3G44bqoJ+SHgc3ymH7e5Ha3J46A8W+S8ZdTdt+g
         OIJgvz5upWnv920Rx2hE6HKMqKoaxlqYTWMkc2UNvWZU3ab5j0vpFZOgIYXMZp7gaxcc
         qLMQ+lk8ggWnpcQG1LCF9riZ8b57dAIAmXE0ou5hs4rrkzoUx08uiwsAX8PkX44eiA/z
         z6Yw==
X-Forwarded-Encrypted: i=1; AL+hErFe6m1S/gi90FApwqlW2y0fK6dsJTeBh5SV5XPPInQ/TPn9OSEAXnJL/F59j7zgJav76Mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD5ZQHVsQstrTcPqkWejQPJoZOLXJKItEDIrPYJqhnvumjrvyx
	4nHz1vR8NPSmlzmPV0W3Sx/obuqPUn9kC8Ekgzx5aWSNpQpn1h/3FLto
X-Gm-Gg: AZFdTZcnJHR6/DrahbDXLXz3UM1cN6qzDU0744x0Ml+3GWW+DDUm9vlizX8UzkvlIOO
	VkNN2ebzSgOYrOXHmLGhK2eELWXWVrZ/6bUR+FCi3sISPNbF+GzFT7fhtS/TU22crvSJAeuMAx7
	mEnBBmymM9230zhZ8KoiPx9pPUFN64q5tPAEGQexLgW8Pz4qI1D8pFWhoZLaLZLwMOc+YfjGi4+
	bW2uZmzimj/stxwpNem3ArNDQKUwprNs+YI2Z9ISLV24sJR9e034SwyePyk2l8h8tHdGTza4REZ
	VGtlUR/QvYVyg8fNAS1xN/fK/uG1TCUVvbqzkwkmQd9g/FQpClodXefMrHfUxZLFuniL6QbpKRZ
	s04uLGanSewrHe7o+/cum9cIDsmOSdISsCb0aNLYB6VQLRpZmb0arOqAlye5tFdZAmDFf5yvVmf
	ACLfPj/lf4H8uIBf2+xjjpvIsadeosbzRxxrlSYo7jZZV0RrpFxMq6/F+jUH3LqlZD5WWw4x3s1
	nsjqt6QKBbqX1MRGe9Hr3nBQ8Eplbc7c7baIW5i8bCCtfX6LhCmKr5KfTxyEHdLIX/2mTMnkOM0
	QFtpw1eGtk7kScMKQDLo0UZ/1SxHzuNO3yUjya+tBWLRJFDK2IAgwV5RzPRh
X-Received: by 2002:a17:90b:3d92:b0:3ba:3145:1892 with SMTP id 98e67ed59e1d1-3bbbb48b26amr25479020a91.12.1798906420957;
        Sat, 02 Jan 2027 08:13:40 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm69554917a91.14.2027.01.02.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:13:40 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH RFC bpf] bpf: Don't queue skbs with the shared tunnel metadata_dst
Date: Sat,  2 Jan 2027 16:00:58 +0000
Message-ID: <20270102160058.3490621-1-vineet789thakran@gmail.com>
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

bpf_skb_set_tunnel_key() writes the tunnel parameters into a per-CPU
metadata_dst and points skb->dst at it. Each skb takes a reference, but
the contents are not copied.

This is fine as long as the tunnel device transmits the skb before the
helper runs again on that CPU. If the device has a qdisc which holds the
skb, the next call on the same CPU overwrites the remote address, tunnel
ID and tunnel options of the queued skb, and it is sent to the
destination of the later packet. With netem or tbf on a collect_md vxlan
or geneve device, a packet meant for one remote endpoint and VNI leaves
for another one.

Hanxiang Xu noted that this helper shares the scratch pattern of
bpf_skb_set_xfrm_info(), which was fixed in commit 552253ba07f6
("net: xfrm: interface: restore dst_orig on every xfrm interface") by
allocating a metadata_dst per skb.

Mark the per-CPU entries with a new DST_METADATA_SHARED flag, and give
the skb its own copy with skb_tunnel_info_unclone() before it is handed
to a qdisc. Devices without a queue, the default for tunnel devices, do
not allocate anything.

Found by reading the code. Reproduced, and the fix tested, in QEMU on
arm64. No kernel modification or error injection was needed.

Fixes: d3aa45ce6b94 ("bpf: add helpers to access tunnel metadata")
Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Closes: https://lore.kernel.org/bpf/48129353.1960c.1a1859496bc.Coremail.xuhx@hust.edu.cn/
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Jamal, on Nov 20 you said you would track this one unless somebody
    else wants it. I would like to take it. If you already have a fix, I
    am happy to drop this and test yours instead.
    
    RFC for two reasons. The fix adds a check before every qdisc enqueue.
    The alternative is to allocate in the helper, as was done for xfrm,
    which also costs an allocation on devices without a queue. I am happy
    to switch if that is preferred.
    
    Reproducer: a tcx egress program on a collect_md vxlan0 sets
      10.1.0.2 -> remote 192.168.0.2, VNI 200
      10.1.0.3 -> remote 192.168.0.3, VNI 300
    Then add a qdisc, and ping both from CPU0, 100 ms apart:
      tc qdisc add dev vxlan0 root netem delay 500ms
    
    Before (first packet, inner 10.1.0.2, sent to .3 with VNI 300):
      IP 192.168.0.1.46456 > 192.168.0.3.4789: VXLAN, vni 300
      IP 10.1.0.1 > 10.1.0.2: ICMP echo request
      IP 192.168.0.1.37391 > 192.168.0.3.4789: VXLAN, vni 300
      IP 10.1.0.1 > 10.1.0.3: ICMP echo request
    
    After:
      IP 192.168.0.1.52608 > 192.168.0.2.4789: VXLAN, vni 200
      IP 10.1.0.1 > 10.1.0.2: ICMP echo request
      IP 192.168.0.1.38713 > 192.168.0.3.4789: VXLAN, vni 300
      IP 10.1.0.1 > 10.1.0.3: ICMP echo request
    
    The same happens, and is fixed, with
    "tbf rate 8kbit burst 200 latency 10s". Without a qdisc both packets are
    correct before and after.
    
    With geneve and bpf_skb_set_tunnel_opt() setting an 8 byte option whose
    data differs per remote, the option is overwritten too, with IPv4 and
    with IPv6 remotes. Before, first packet, meant for .2, VNI 200, data
    02000000:
      192.168.0.1.29489 > 192.168.0.3.6081: Geneve, vni 0x12c,
          options [... len 8 data 03000000]
    After:
      192.168.0.1.55633 > 192.168.0.2.6081: Geneve, vni 0xc8,
          options [... len 8 data 02000000]
    
    Leak check with kmemleak: vxlan and geneve, three rounds each, about
    4800 packets in total through netem (limit 5) and tbf, then the device
    was deleted. No leaks, KASAN or refcount reports with the fix.
    
    Tested on the net tree at a3aa9c4fb370 with KASAN and PROVE_LOCKING. The
    patch applies to the bpf tree at 204d9a620 but was not built there. Not
    tested: allocation failure, performance.

 include/net/dst.h | 1 +
 net/core/dev.c    | 7 +++++++
 net/core/filter.c | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/include/net/dst.h b/include/net/dst.h
index a692fe85f..6cd381be0 100644
--- a/include/net/dst.h
+++ b/include/net/dst.h
@@ -49,6 +49,7 @@ struct dst_entry {
 #define DST_XFRM_TUNNEL		0x0020
 #define DST_XFRM_QUEUE		0x0040
 #define DST_METADATA		0x0080
+#define DST_METADATA_SHARED	0x0100
 
 	/* A non-zero value of dst->obsolete forces by-hand validation
 	 * of the route entry.  Positive values are set by the generic
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e41..ac8c15418 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5069,6 +5069,13 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 
 	trace_net_dev_queue(skb);
 	if (q->enqueue) {
+		if (skb_dst(skb) && (skb_dst(skb)->flags & DST_METADATA_SHARED) &&
+		    !skb_tunnel_info_unclone(skb)) {
+			dev_core_stats_tx_dropped_inc(dev);
+			kfree_skb(skb);
+			rc = -ENOMEM;
+			goto out;
+		}
 		rc = __dev_xmit_skb(skb, q, dev, txq);
 		goto out;
 	}
diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3..df07892a9 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -5157,6 +5157,8 @@ static const struct bpf_func_proto bpf_skb_set_tunnel_opt_proto = {
 static const struct bpf_func_proto *
 bpf_get_skb_set_tunnel_proto(enum bpf_func_id which)
 {
+	int cpu;
+
 	if (!md_dst) {
 		struct metadata_dst __percpu *tmp;
 
@@ -5165,6 +5167,8 @@ bpf_get_skb_set_tunnel_proto(enum bpf_func_id which)
 						GFP_KERNEL);
 		if (!tmp)
 			return NULL;
+		for_each_possible_cpu(cpu)
+			per_cpu_ptr(tmp, cpu)->dst.flags |= DST_METADATA_SHARED;
 		if (cmpxchg(&md_dst, NULL, tmp))
 			metadata_dst_free_percpu(tmp);
 	}
-- 
2.43.0

