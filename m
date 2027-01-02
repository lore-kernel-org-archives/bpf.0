Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853017;
	b=kRNuVOLU/apwPxpbhJaE2qhDpoSt/DH2V90H0GGEJggR/KKYa+J3S8DEwlJymm3hCWQs
	 pyx3ozhizZzBFnEERUCcwlNlTVR/9i2TrNUOUi9UIPBH9Bf+sr6U0UXdXhqHpOs60+RxE
	 93ZzluHlveWMCXHwLtBgbFgAR/M/Zeyf6+mIhMvZh3IecN8NcNLtDkYPrMtnLfIsvqRq+
	 ctK9tuv8F6EyD58x+88tL095KmV42BqMVJHMbMc99gO39fVs/5upHbJBC+p/TnyOFNIrP
	 RrLGXUqz9fy3KapVv/MLMO2o2n+nqk8xGWe2jZgXV+gadWaHPj6PYIJOEcZL6DZ3ZhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853017;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRUiO0Isqh3Zh+zK8WLxZ45AHhMoh30hBks/9y6wQbw=;
	b=HZptT/jgimMLH5kwu1Lub9EPXHnZy/JHSUjkyTrQO4AFkvhxP0KLkC/97rH7g95Ga9eS
	 wNv8Sfna6wlE2LH/QNu+YipMX7Nfe9j15PuzlYKAxq5CDbtmHOi85KAlJqrQGQnd5FsaS
	 1mEW+X13fO69V7G1BXdiU4ZuFXmGqHdbrs84P4M2B4zlWoexPTumDpdjyFaDFwMuWZfKg
	 8QiH3KVxr9J/l2K7xvvSj+PQJzvoeWux9HJEsnbHhvncaHzXK/cL9ssDbH+M+GWZDMUNO
	 097dfyLrFpLwiXS0sjNW/lY820B9fhf7of7O7itj8ip+95icxWES/l0f7RzaID9DHVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="z/XIiPQc";
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFE71606A683;
	Sat,  2 Jan 2027 01:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE71606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=z/XIiPQc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=z/XIiPQcfe9Dn3COI30gaBLa5cuoivyMJqZqfkoFH+7KP5iRo/BlcrZciR1XpTiksJnw3M24TN8bC
	 OFnkphzC92s74Nz9K27VipShQxApDmA+C2K6I5Xk92r4/STz++CFlEmLwUQ1RZaYbktDuQlPKLNlES
	 VL6SIWxiSyau6Uus=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b385190c7f-69946;
	Sat, 02 Jan 2027 09:23:33 +0800 (CST)
X-RM-TRANSID:2ee66b385190c7f-69946
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b38518ce4d-ff5d8;
	Sat, 02 Jan 2027 09:23:33 +0800 (CST)
X-RM-TRANSID:2ee66b38518ce4d-ff5d8
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	William Tu <u9012063@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Thomas Graf <tgraf@suug.ch>,
	Pravin B Shelar <pshelar@ovn.org>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 1/4] ip_gre: take the checksum flag from the metadata for GSO
Date: Fri,  1 Jan 2027 17:23:21 -0800
Message-ID: <20270102012324.87438-2-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102012324.87438-1-yanhaishuang@cmss.chinamobile.com>
References: <20270102012324.87438-1-yanhaishuang@cmss.chinamobile.com>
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

gre_fb_xmit() builds the GRE header from the flags in the tunnel
metadata, but takes the GSO type from the flags of the device, which are
empty in collect_md mode. GSO packets with a checksum then go out with
stale bytes in the checksum field, and the receiver drops them.

Use the flags of the metadata, as before the commit below.

Found by code review. In a VM, 1.5 s of TCP to a peer that verifies the
checksum transfers at most 1 MB before and 4.5 GB after.

Fixes: 5832c4a77d69 ("ip_tunnel: convert __be16 tunnel flags to bitmaps")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 net/ipv4/ip_gre.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index dd2e84302d44..7aeec842d9be 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -534,7 +534,7 @@ static void gre_fb_xmit(struct sk_buff *skb, struct net_device *dev,
 
 	/* Push Tunnel header. */
 	if (gre_handle_offloads(skb, test_bit(IP_TUNNEL_CSUM_BIT,
-					      tunnel->parms.o_flags))) {
+					      key->tun_flags))) {
 		reason = SKB_DROP_REASON_NOMEM;
 		goto err_free_skb;
 	}
-- 
2.43.0



