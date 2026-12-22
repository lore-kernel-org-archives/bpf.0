Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950413;
	b=X49XRI7HDCh2YwVqynRCuH5OgtiS2EpoRWh/PE12zChJhAsvnX4FzRI7blMKIuNVzYsW
	 3mN5hx4zgIVby6aZjhoh+5Q+llfpO1Z2lUYjIRL2Y6LYyLOU9gFzLodhharfwOEypRJSr
	 UEbqxJvHfOI3nbtMZOf5sZyKC2oVMCheSP8xsfJnpkkdRxKlyXNH19Xusp0hrE++Wc1pI
	 uEwRN1c7PlffQSsxnEC4vEuifXLuvuk7ILt8LTFuCaDdrX9YQKzwOemzgUYGR8e3gO0V7
	 ow3C38pL98yc1+EfvcoZGLoqetkkQ9kveCL7mDjoEU9t8JVEsc5XD/UWVNH7xcqs1ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=feH5dKl3iSo9E8V0Ikz0zW4nKxiGm9hOjGP4sCd4M2Q=;
	b=4aYc4OZ5YCzqX7wGEZ9J3XXPar1tuyzs9g2z5aRIRc4HYQqaAd1F4Nlp/sHZ1w2H6LgS
	 Rj5sch6IoTPq0dG8o/H9gPMlfDk5ubc25JNnNB4HgCRmDOgA/zGxNbx4EQ/NpksC96dLj
	 sP1SEY8nQVzegh7yqrO+NRSWzWzwZYA4c9m9iWxgc4elwPmaMp3lgEu3fLhVMGVxbyjnm
	 Ud/XTu338VdhVx+YJ91CygB+CHBr1MmfLDkeeVRFsP9sSmSb6wdu594MgR+1mSwqXdKCq
	 238KB84W8xaFBk+k7VyN+BUewOvj++94i3Doi8VpbyJNeS2hLTxkm4jCeN3ryosdong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Lh/gniFi";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17763606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 14:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17763606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lh/gniFi
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so505871a91.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 06:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950412; x=1798555212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=feH5dKl3iSo9E8V0Ikz0zW4nKxiGm9hOjGP4sCd4M2Q=;
        b=Lh/gniFij55z3F0ipN7QK+Q5VMCNy7LeRahdqdVkKBUxPLk0V4dWyZkNb1hGcRZsr6
         nQZkabrMHCiU1NR6u+8icVNsaHxMhhuysPce2ZFOBQLk4W3lUjutGmAg1+voYhD3PLzK
         xm7g5vAdIVAjn6XAupjRcXtcDp6NHgGmspPcW9yTQ9DM+zOMj2Wz0pSeoX3dbd/VI17S
         FQ3PDK3YOXvZQRy1QZ/6amH8xT3i3vtfqWGAUJUEwIWxwUVsOYf5/oDmiHU7YQb+fWq/
         Jk8uxuoO26mfNkBf4qvJRYhWecpkJmY0reKkJm1iXHSs+zZnUTfWEdcMiNqICh+f2eir
         W/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950412; x=1798555212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feH5dKl3iSo9E8V0Ikz0zW4nKxiGm9hOjGP4sCd4M2Q=;
        b=iKxrgELAWEpkuWdEZwuQi/8cCFUCBLQk1amfxDFVOGA0vOQNQ3xzDWqsFELas73QN+
         GnwaXpsVFVuBIMr0ZRsib1xRY/znfBu/v+mls6ncLIph+da11sEHBVUi0Wwo9DodejAZ
         vchWkb8Rq2yshnQgqQduBMFUPPJ97lSyw7aoyLKlrJkVj0xmfN8Jp+8+fnPVo5qZM3sv
         /BeYbEXjgtxDhmYdL/Nsl6jrpG21SK8jB4zLaLpdMgwYqHen3SkrhSbsZrF2EWl04mcx
         CsAitbSd8Necu3eoE5DaKnu4bEN9CrpUdy3prcNDBofnIg9JsNyM4BS04x+AXax6HQkE
         1P9Q==
X-Forwarded-Encrypted: i=1; AL+hErHk543Z5EtTceDi+d7vqoO8ITfnLliJ9FG3KiPXgZ0Ib+Q8qyO2e+ao+DdxlAYBFC89jwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvrwLjj8D/rArLaQ4ycIOZsBdM0zbvvJftQzgkbnpjsi9QpwBx
	HsG33lIZ/ppi6UC+xT+1z0u227I7xZ7miEkuBQT+FOHjYO5K28fO+cSE
X-Gm-Gg: AZFdTZeeO1M8JUqYsfh/bvUGGAFf92NT1CDDuQypiLbP5PXzTjouGj1RCGW6hGk3/YV
	yV1FSlqhdv04DggX3z4kXbTTrc9HV6fx4YNRvP0D7vdP3vkeSOX0UqdHzgoQsePNhzs+fy1JiAq
	NINtNTH8R9BJfMYsB9IkyljvwVI5PRjJmC49LqrCiFfvFoGCkiNoA4YfKPvSk/bHAtQEEpUXJqY
	OtYPd0YFUlg8hIsXQhN3viSfdYeAzu/VdD6EimwvYJbkQva6L4qLoVDR/D7fPsnSpBlEQEjH+TL
	YTPiwlQOnfq9Qh64Z9fGtTCL345pqj6HKPW2w8Z0z+zhEe95yqAJmJwygCI305gfsXiGOaSAXI0
	rOCtIeSrBrHGHt/rPh6tLZLd8/vfmVXuXb33T0VuGBTUPeNjek8RThq7n9c4v4JyWVkLlyV/Tm+
	hvnHtf8PI/lBOmmkIuf0j2D7LJnjkxkd3AJ0EOFeDGSgGOOttAfH0vc3weTZUy3te4lj/mp5oli
	OVWMHvlre7orUFbQQrRz4Fud5EFxUD+/wyakX0MkOJt0jMeUnyg7BtKSpIv3NkmRFo6Kb+kinmM
	HXjV/Wn8UXLXp/JiCIUf8oXDtLma0T5ukXXdzYVpbQLvDSHCxr9A7gjVWxWQo4rbDbXgKGa3Ca6
	StmAFw7QOD9VKJ9J7BtHvSkWHJ3EHFxIUgNI=
X-Received: by 2002:a17:90b:3846:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3bbbaebb50amr2094345a91.8.1797950412310;
        Tue, 22 Dec 2026 06:40:12 -0800 (PST)
Received: from ssy-wujie15pro ([43.108.12.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm17406428a91.9.2026.12.22.06.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:40:11 -0800 (PST)
From: SiyunaSun <a879650736@gmail.com>
To: netdev@vger.kernel.org
Cc: alexanderduyck@fb.com,
	bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	Siyuan Sun <a879650736@gmail.com>,
	edumazet@kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org,
	steffen.klassert@secunet.com,
	alice.kernel@fastmail.im
Subject: [PATCH net v4] udp: gso: preserve outer pseudo-header checksum for non-partial GSO segments
Date: Tue, 22 Dec 2026 22:39:44 +0800
Message-ID: <20261222143944.586571-1-a879650736@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Siyuan Sun <a879650736@gmail.com>

When forwarding TCP traffic over Geneve through a bond, a second round
of software segmentation can produce packets with incorrect outer UDP
checksums. The receiver drops these packets.

skb_segment() can return a UDP tunnel child that remains GSO without
SKB_GSO_PARTIAL. If the inner checksum is CHECKSUM_PARTIAL,
__skb_udp_tunnel_segment() calls gso_make_checksum() and overwrites
uh->check. Non-partial GSO segments need the pseudo-header sum in this
field for a later software segmentation pass or hardware UDP tunnel GSO.

Keep the pseudo-header sum on such segments. Continue calculating the
checksum for non-GSO and partial GSO segments.

Add a veth/bond/Geneve forwarding selftest that exercises the two-pass
software segmentation path for IPv4 and IPv6. Disable TX checksum
offload on the bond slave so that the receiver checks the outer UDP
checksum in both cases.

Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
Cc: stable@vger.kernel.org
Cc: steffen.klassert@secunet.com
Cc: alice.kernel@fastmail.im
Assisted-by: OpenAI Codex <noreply@openai.com>
Signed-off-by: Siyuan Sun <a879650736@gmail.com>

---
Changes in v4:
- Add the veth/bond/Geneve regression test for IPv4 and IPv6.
- Check for UDP checksum errors at the receiver.
- Clarify that drivers and later software segmentation need the
  pseudo-header sum.
- Drop the inaccurate remcsum description.
---
 net/ipv4/udp_offload.c                    |  6 +-
 tools/testing/selftests/net/udpgro_fwd.sh | 75 ++++++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95f..83aba5be3e 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -295,7 +295,11 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 				       (__force __wsum)htonl(len)));
 
 		if (skb->encapsulation || !offload_csum) {
-			uh->check = gso_make_checksum(skb, ~uh->check);
+			/* Non-partial GSO segments must keep the pseudo-header sum,
+			 * as expected by drivers or a later software segmentation.
+			 */
+			if (!skb_is_gso(skb) || gso_partial)
+				uh->check = gso_make_checksum(skb, ~uh->check);
 			if (uh->check == 0)
 				uh->check = CSUM_MANGLED_0;
 		} else {
diff --git a/tools/testing/selftests/net/udpgro_fwd.sh b/tools/testing/selftests/net/udpgro_fwd.sh
index 9b722c1e4b..0f4f20e401 100755
--- a/tools/testing/selftests/net/udpgro_fwd.sh
+++ b/tools/testing/selftests/net/udpgro_fwd.sh
@@ -10,11 +10,16 @@ readonly DST=1
 readonly DST_NAT=100
 readonly NS_SRC=$BASE$SRC
 readonly NS_DST=$BASE$DST
+readonly NS_GW=${BASE}3
 
 # "baremetal" network used for raw UDP traffic
 readonly BM_NET_V4=192.168.1.
 readonly BM_NET_V6=2001:db8::
 
+# "gateway" client-side network used for forwarded Geneve tests
+readonly GW_NET_V4=192.168.2.
+readonly GW_NET_V6=2001:db8:2::
+
 # "overlay" network used for UDP over UDP tunnel traffic
 readonly OL_NET_V4=172.16.1.
 readonly OL_NET_V6=2001:db8:1::
@@ -25,7 +30,7 @@ cleanup() {
 	local -r jobs="$(jobs -p)"
 	[ -n "${jobs}" ] && kill -1 ${jobs} 2>/dev/null
 
-	for ns in $NS_SRC $NS_DST; do
+	for ns in $NS_SRC $NS_DST $NS_GW; do
 		ip netns del $ns 2>/dev/null
 	done
 }
@@ -324,6 +329,74 @@ for family in 4 6; do
 
 	run_test_csum "GSO after GRO" "$OL_NET$DST"
 	cleanup
+
+	# two-pass software GSO over bonding + Geneve
+	GW_NET=$GW_NET_V4
+	GW_PREFIX="${GW_NET}0/24"
+	GENEVE_CSUM="udpcsum"
+	if [ $family = 6 ]; then
+		GW_NET=$GW_NET_V6
+		GW_PREFIX="${GW_NET}/64"
+		GENEVE_CSUM=""
+	fi
+
+	for ns in $NS_SRC $NS_GW $NS_DST; do
+		ip netns add $ns
+		ip -n $ns link set dev lo up
+		ip netns exec $ns sysctl -qw net.ipv6.conf.default.router_solicitations=0
+		ip netns exec $ns sysctl -qw net.ipv6.conf.all.router_solicitations=0
+	done
+
+	ip link add name veth$SRC type veth peer name veth_gw
+	ip link set dev veth$SRC netns $NS_SRC
+	ip link set dev veth_gw netns $NS_GW
+	ip -n $NS_SRC link set dev veth$SRC up
+	ip -n $NS_SRC addr add dev veth$SRC $GW_NET$SRC/$SUFFIX
+	ip netns exec $NS_SRC ethtool -K veth$SRC tso off gso off
+
+	ip -n $NS_GW link set dev veth_gw up
+	ip -n $NS_GW addr add dev veth_gw $GW_NET$DST/$SUFFIX
+	ip -n $NS_GW link set veth_gw xdp object ${BPF_FILE} section xdp 2>/dev/null
+	ip netns exec $NS_GW ethtool -K veth_gw generic-receive-offload on
+	ip netns exec $NS_GW bash -c 'echo 1 > /sys/class/net/veth_gw/threaded'
+
+	ip link add name veth_slave type veth peer name veth$DST
+	ip link set dev veth_slave netns $NS_GW
+	ip link set dev veth$DST netns $NS_DST
+
+	ip -n $NS_GW link add bond0 type bond mode active-backup
+	ip -n $NS_GW link set dev veth_slave down
+	ip -n $NS_GW link set dev veth_slave master bond0
+	ip -n $NS_GW link set dev veth_slave mtu 1600
+	ip -n $NS_GW link set dev bond0 mtu 1600 up
+	ip -n $NS_GW addr add dev bond0 $BM_NET$SRC/$SUFFIX
+	ip netns exec $NS_GW ethtool -K bond0 tx-gso-list off
+	ip netns exec $NS_GW ethtool -K veth_slave tx-gso-list off tx-udp_tnl-csum-segmentation off
+	# Complete checksums before crossing the veth so the receiver verifies them.
+	ip netns exec $NS_GW ethtool -K veth_slave tx-checksumming off
+
+	ip -n $NS_GW link add dev geneve0 type geneve id 100 remote $BM_NET$DST $GENEVE_CSUM
+	ip -n $NS_GW link set dev geneve0 mtu 1500 up
+	ip -n $NS_GW addr add dev geneve0 $OL_NET$SRC/$SUFFIX
+
+	ip -n $NS_DST link set dev veth$DST mtu 1600 up
+	ip -n $NS_DST addr add dev veth$DST $BM_NET$DST/$SUFFIX
+	ip -n $NS_DST link add dev geneve0 type geneve id 100 remote $BM_NET$SRC $GENEVE_CSUM
+	ip -n $NS_DST link set dev geneve0 mtu 1500 up
+	ip -n $NS_DST addr add dev geneve0 $OL_NET$DST/$SUFFIX
+
+	if [ $family = 4 ]; then
+		ip -n $NS_SRC route add default via $GW_NET$DST
+		ip netns exec $NS_GW sysctl -qw net.ipv4.ip_forward=1
+		ip -n $NS_DST route add $GW_PREFIX via $OL_NET$SRC
+	else
+		ip -6 -n $NS_SRC route add default via $GW_NET$DST
+		ip netns exec $NS_GW sysctl -qw net.ipv6.conf.all.forwarding=1
+		ip -6 -n $NS_DST route add $GW_PREFIX via $OL_NET$SRC
+	fi
+
+	run_test_csum "GSO after GRO over bonding Geneve" "$OL_NET$DST"
+	cleanup
 done
 
 exit $ret

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.53.0

