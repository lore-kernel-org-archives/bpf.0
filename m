Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447388;
	b=yLU8Q7lQhTO4EL84jo0xzgFrwD/wt/JxisaZf9rfq58yaIdexY85D8oHCccNgYAzP7zb
	 pKkJ3KJKUVmV2lO3ayHu1Is+8LrtNC98nO9BRverIaw9+qY38yGiA9FmhzuA25+sakiIu
	 zEEoAK0OXTKI0fUKZhnjiwGd7dGIEWjow7a5qVm3Y0aFmB9MBPvgGnRThGvXN5CXlPSL0
	 LzNx7iVMsXPO6QTUHB+1WFTmxLOgpz+iTBmt0zipOndaJSlVQBBTLl7F/3dddVWjSSHub
	 09zTY2qFp9p62OD5Tjos8pt9e9jmVUGAIoilSeA499poe5eELzNGTgrYJ87ZoJTiYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i071VLTyGVur6Dyj8TAR6QkZr81wS/ZNj15Wg24ESpg=;
	b=s4t13eIGsAaWGJdIIDi8NQX/XBXipskJeVy1OFaEpf5TaMTK3SA62xLs5jzQ+MYO7LlP
	 ZCCytuqE0Wxl1XuvTSFxdtl1oxtGT091yc7J1EN6WmSbfnc/xt7dLyJmri88xrIg9/Eqx
	 eGKXOjVnN3UHaXWFKwM40bZiWCRy4MmmpiFKGScEZYNhke1GWQW1hTprlgdI8FgCwmYNR
	 v1age2FbPnokkNvRJB4+jwYSL8FxXPkU+8FyytWgX9tbWS0XSMuog5IgFg2Piiz4iWcJ6
	 BKgou9M8sEY5O8znYMGhyGnNiJw6dfeyX9ns340cMm19NjT6HdQol/5pE374n7TTh7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GCoYeIHH;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334D4606A321
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334D4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GCoYeIHH
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5298ef30cso7572625ad.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447387; x=1798052187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i071VLTyGVur6Dyj8TAR6QkZr81wS/ZNj15Wg24ESpg=;
        b=GCoYeIHH1eybhmBF3BiWiw5ZEsWE71hMnQZ6w/T1sUojfV6y+oNu6rXscKd23Gbfdt
         tLHELlwLt6NA7t+z2urFGnaHp/YWqjN41ry8SV+nuKRGafBYfJNn293Df9XBsLW98Ens
         pfz6lTIc6YVu7rXXvLEHzzKizjeQ8ZxL8HGsyEL/h9ggQ9L2L5sgheX6QQmo6u8+oYgw
         Y+o8e7eda0hEwKiriN9HtpZ1rWv7cHxAVWORdukG7C2co5BLfyi1TbXjnJzIHuaheUIg
         5IJd7RmcIWCM0ZxksTWQnSzwsNHbtqoY4DklJxeboRKpfALE+DyjeOltXsXSBlj9MnoV
         svlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447387; x=1798052187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i071VLTyGVur6Dyj8TAR6QkZr81wS/ZNj15Wg24ESpg=;
        b=EEo0yhASAaADAh8aqo1TBJdAJi0304gNXkWu4mAVXuZn9jQEXF6nBSjVpuhGIgL7bW
         TBeKMvN3zcS7uaJUNgpzhk3dyR3yskFNQ+q+z2vWZibs4prprh4mwxuA0tLYUQ4+iH93
         qXYmV/8/M8IklmFbFGTBx1BXidSxNZC1hGYmgBPOdGNNipmDNp9/adUgBU0ToqaPGDZn
         3cwLmPETnq+8Q2/CYRkNebrlkHx78BTRJkFgID+iSsgvnumzqYm3l7QnBExjkIlTJFrL
         p5Szi8t6oOfRllcc2rY80BCcRcgu11GmmWHUx9jOLsDShXOhyaAokqSPxzf6SGk/5mYp
         5mTw==
X-Forwarded-Encrypted: i=1; AL+hErF89EBt4AMJQtDbYskf8GlFDoXJiskJ5P547uDr6vvg2WlUahEnHfqxFcMy4EwVa8Au9hU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBoVSQxi5WGsbTpGmPepdZJTncV237Qg8HXN27tE5aGRR9v5Gl
	Owx6OBRB6+ZYT884z7DyJmJF49mztk1Iru5b/49R02GKyD0MsT3vvybH2crNdtriSSU=
X-Gm-Gg: AZFdTZep7/tB+KVPKEzkbK8WLCRUQ+WvHZYX/vHA5Ol8YI6vkNVqdVeNKbWiCIHj+9d
	qElWQok4BEqGFlhQIiLAMAp6p+jJKH+krTfrliTq3ZKRs9uQ5k8ER+cBSXVCz+/yNGyPjmbHGvg
	wfjokgYmagqdha8YtHXA26ZsuDSXc4Lkm5FBIMRu5wr/a3apBN1uwb3WfjlFKvQxgIe6kIfdqMW
	HUAnyMHc83eAgIotIGovAtyHMemWimL3mtHxjgh6oNAY/N0z4R14tfVvcB7Nbf1DlhiF52o0mBB
	XVPqdrJbOQJ5qWQMbEqpTL0I+voie+DK8t28IDkKOEXS3OJ9NMIhJZzLQe97jjIp+VOGhCO4wy8
	dGO4W+Sb3Lv3KB6PNPjry5CkXdQVoMFyE4Uuh+ZlDIEPcZRb6REQnQeYJfvygeiMH0QarcSD3AW
	gy+ijUSfEqsJ493YxfcCzDT15yhyPmSnZnZGZ/FD40RFrsIk0NzcMcU7JDUnPAxW0+RgD1lPkvM
	CaxxYtRTrtr87WxSB6wFZFzHOkmgmBJsMEz1iUFVY2G1prqmBQN/204DZ7OPW8B1EoPERLUsVh9
	xEhzpTI4/K3oLwoiTqUwq1PDTV1uzINepbQCc0OuOX47GVuYbPp4cAwkCfSSN4TBg/p/ROrOX3l
	ka/kROFBpxI/oDZPrKuYE3O2LIWRjc1HMbCY=
X-Received: by 2002:a17:902:ebc5:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f5212c7474mr36471305ad.58.1797447387523;
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 1/9] xdp: free the frame copy when redirecting an XSK zero-copy buff fails
Date: Wed, 16 Dec 2026 10:56:14 -0800
Message-ID: <20261216185622.5655-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If the redirect then fails, e.g. because the
packet exceeds the target's MTU, nothing frees the copy: the driver only
knows about the original buff.

Free it in xdp_do_redirect().

Tested on ice (E810) and mlx5 (ConnectX-5) by redirecting to a veth that
does not support ndo_xdp_xmit: each packet leaked a page before, and
none do now.

Fixes: e624d4ed4aa8 ("xdp: Extend xdp_redirect_map with broadcast support")
Fixes: d53ad5d8b218 ("xdp: Move conversion to xdp_frame out of map functions")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 net/core/filter.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..ffcf41283d46 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4784,12 +4784,25 @@ int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,
 {
 	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
 	enum bpf_map_type map_type = ri->map_type;
+	struct xdp_frame *xdpf;
+	bool zc;
+	int err;
 
 	if (map_type == BPF_MAP_TYPE_XSKMAP)
 		return __xdp_do_redirect_xsk(ri, dev, xdp, xdp_prog);
 
-	return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame(xdp),
-				       xdp_prog);
+	zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
+	xdpf = xdp_convert_buff_to_frame(xdp);
+	err = __xdp_do_redirect_frame(ri, dev, xdpf, xdp_prog);
+
+	/* A frame converted from an XSK buff is a copy in a page of its own,
+	 * and the XSK buff has already been released, so the caller cannot
+	 * free it on error.
+	 */
+	if (unlikely(err) && zc && xdpf)
+		xdp_return_frame(xdpf);
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(xdp_do_redirect);
 
-- 
2.47.3

