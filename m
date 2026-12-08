Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715939;
	b=WAb7Sh5xT4AUybRinS1OhYSQFyTsdZlXzbFaXrYSOfSd/vXMbyWAEYnCVgDh+xMZFfBR
	 rEdO3CEdZLi+sBJR5aZT+9MIa5Afh7UGaxKVfuQ+2ZEsGfczCI0tpDXi3YM77P/cz2ysF
	 x3AutZ63TXH9Ol5TJCamFCr4TbCUecOoICuAC6/4inV4v5OKtDwH9OBZFao5CYM4UhLQ1
	 apUBU1WObEfxnMRV/heth8sT6Ud+n7WXPrC7kRYheL4vs5dhm9KaGGVDMqL5J2N1SBldS
	 J7m+bmnv9YTpEf+f4VRPDSzZVukTOLQYsOuYYj8PuulI28sZd+YtamwlqJF4Ld9KjyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715939;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xv3AxEstcBtD6Ct80PZERsOxFoMDQdOWHvsowR39+0Y=;
	b=NsX1iiaokzo8bldIpu3tPvurFWPNxVb36cr2rQoIl4QnyXUpEihOTC9v0VM2ChFvTmJW
	 FJFCBoMZeqdtNPy7q/wom8jo1ryLgCKFicpgW/nJO0l8n6TQn9hVTtFDzYs+SDh6ENk60
	 wUQXidfScut4mk5eV+cAaP9zziTpaTCQ7ggy8YCbIbwHXUChyfa6x9QNye8wG8JxrbWl0
	 Ywy9+8mJiptok2CnB7Cf8K4c6WK4lIAMLJQ6cF+OLxaKF2ngW9J05mP75NDAmQ2k1Xv+D
	 TeZwZ8psQy7AUjSJ/1ld/o9uYE44quSJnXOjkgpGYiZYRT1eo0eEMfZ7l1xzduQUxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hjemalqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9DFE7606A31D;
	Tue,  8 Dec 2026 07:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hjemalqk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 60F4B1F0092B;
	Tue,  8 Dec 2026 07:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715938;
	bh=xv3AxEstcBtD6Ct80PZERsOxFoMDQdOWHvsowR39+0Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Hjemalqk6jSa1qH/7/aSoLARKVQvqQYizP0tpV5iltdySWRT6dL+fnpwrd0AwwY3/
	 +LaLHe9Qu1pj42ym0redbMiyhFtLotOYmKA0V6r1LVQ4TDX6+AVCCoqinV5dLfggp+
	 fAVlevDXYTJDhVMBwNWBfyjfce7IjdgGKLrJs198pnJ6FS9VPXtZDxfDWOEV7G7w/x
	 Mvxagw3G/AZtwvuwjPtyVpRlOzfsGy1gbA40cROBApnVEIvyU+VgNhljX175Y+mTyo
	 BE2d4Z8q2BAE5RqBNpwbLP+Vh4TWqSV6s8PlC/Nx0xz0RVxjzsxnpQdyxFThHAVXVp
	 srC870RCKgCXw==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>, Sasha Levin <sashal@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, Dan Rue <dan.rue@linaro.org>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 linux-kbuild@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203184837.390792-1-sashal@kernel.org>
References: <20261203184837.390792-1-sashal@kernel.org>
Subject: Re: [PATCH] kbuild: sort the config fragments in kselftest-merge
Message-Id: <179671382109.973076.6514390955811039089.b4-ty@b4>
Date: Tue, 08 Dec 2026 08:10:21 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=721; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=YDaXxCzy0JEqpllynmSAslZlN/sgyVVqe64abS+in1A=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrF61hH3qgUZW5wcGg+eKTZ2dX3RN6lXRCV3+uk
 oFPRDj7PZSJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxetYQAKCRAHUgpwFiYS
 ab/mD/4t25ojpV8eM5Gg2vVrzqyXtbBGk+aHvPVnEchiBU6nJ6eWUsXl8uPOa6DG9S83OgI9tRq
 uYjNRyflZ2lfKND5+/jUrQyHj5RSKKvr4BzZliihjdo+7OLdHqnOUyK3UmoOefnYClJGCFzXBEa
 3gssPbTC+eFi54gk/ZkjOsvgpzi3Ewj/B/UzNympKQfpeHBsCvCAL35T65hm72htWGXnibPes1D
 REfqGa/kbA8B0oPHq/w4ngW7p0savFlJDy1KkL4/agqDW4+SZmv6k14Ya32JCglKGTOpSqnk1Z2
 06yEyQwHubfMrQnuGI/GaA0o430bQXkr1CSQJE+l5ZpK02vF3ljB5G1jlBaKCoNeA2xSmpIh7nK
 9sa/MTYdbrPhND4pTU15OuqWx/joHXFY3jYV9Y/OdrJ2obD4feV33TdEVLRL/280Hs5JEpZXxzP
 H6ZREW+yOhkyCAy3SHEoSZdFWDgJoOsBNGWdeWbVBhah5OJy6AFCt34JJWCDGJjaaaEut7hDdrC
 UmB1nFS22fQ7NKGohnwaMnNJXyZwDVGSTH3WG4l0UE49dsy0UkpbTm6hVqVv7Knqyo1F9pmo1me
 SNEWIHkjyTGRLbJRWPj+4LEwPRi8+Xy5ZKpNo1ZxJlgNgga8WkhoakGvBjstzlQtZlBIsoG7aC3
 YkkipQAYtdPoRtg==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Thu, 03 Dec 2026 13:48:37 -0500, Sasha Levin wrote:
> kbuild: sort the config fragments in kselftest-merge

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kbuild: sort the config fragments in kselftest-merge
      https://git.kernel.org/kbuild/c/18ab76aa

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas


