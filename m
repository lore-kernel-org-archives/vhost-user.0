Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.243.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812316;
	b=tOqhwi8oN27kmk9wC8yy+chtrI9SOXRo1MJybye5FoTgLKXC2Nk16Ubu4b8XQxsMBp14
	 6blnI8V1h53u/GHFpajCMOyXSzpF5DwT+H33XEJMOzx7XfVU4QkonnhWGctFRPzU1a4bM
	 DlTvW+yZGu3lay2AAdA9bpbZ6OIOXTBrXk9fGz4ly1bDh37Pd5MFetHzKYDyCAr4prVjl
	 AMJr4DCc5DCwWyRaEm5gX/eAoWa8bNRY9bGoeCvqDnSwaf9Cms3bqsOboBPSnc+vS/hWc
	 0oiVGvOJ+XSVv1BFus397iiqfVd6v5qjqi+sI21/J8EswYb2fG5jBiOw1bbENfHu64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812316;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ty/vndia94b4E9PS3r1hu1jG82n/qzWCDK1XFU4Yc+w=;
	b=nxaKZpozAAOTfl2WZ9yy/i8H6iwTjDL3Bo8PAyW4Z2bghuDL04E4buOxYl95lQEZdHMy
	 cb3+i+V+Yeiz4Xn3dFpELvrBBQYRgTm/nSLbanfFJrEipmmZEpt4uXZsW8vgOVs4QB7p4
	 hIvmvMjhzY441PAWCVx85gufUgH9N/I2Xn3alOK3QxOMaO3GnNLsRaD9ezOO+vkuMGeOm
	 Yv5rbHrQbsHkbpqJPFSkKOSPasjylMwOE1bljIlPumx34JOflAbNb5e+wteKUVFVG0gYr
	 GE3Br2wfqk8WzxeJi75En1sYLLOfdTI7yPj2KmOgFWFea5JILo+Q5/dx6yZJEjQgpAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rsg.ci.i.u-tokyo.ac.jp;
	spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp;
	dkim=pass header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=Dt2Kv07S;
	arc=none smtp.remote-ip=49.212.243.89
Received: from www3579.sakura.ne.jp (www3579.sakura.ne.jp [49.212.243.89])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0A1606A31F
	for <vhost-user@lists.linux.dev>; Fri,  1 Jan 2027 14:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=Dt2Kv07S
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
	(authenticated bits=0)
	by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 701E4h8Z050936
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Fri, 1 Jan 2027 23:04:43 +0900 (JST)
	(envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=Ty/vndia94b4E9PS3r1hu1jG82n/qzWCDK1XFU4Yc+w=;
        c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
        h=From:Message-ID:To:Subject:Date;
        s=rs20250326; t=1798812283; v=1;
        b=Dt2Kv07Swvb5P3cqOlZrQ0h81yAsN550MvnQTCKdMvulRAuO96N6a0rc9/hMnv64
         ZpL7LDr9cRkxdmuJRgKfkI9WQwMy1JX6SGUkQzJ5Sn9j6n++SlEy5cq0kGWiN7Pu
         yziqV+oC50I5XgOiSw76rSKiol/5qxyz9fKIGPMLZqOijP4BwzCWb4HqWs8Eislk
         nvYDBknvDnJZajCiit3QM5Bw+ET5XhB8wGGi31KJvsOaS1MH/HMZ+HA7A7FxC3QP
         a+ssEE8dMlvc6CIqBLQvILG0uE4nDHvFgMTAhjzqdECzWvi5lga8gck/3n3PBwer
         CW+E5gSd+URpb0wFqBqYJw==
Message-ID: <77af1bf0-38f2-421a-a277-a0d2c975b08b@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 1 Jan 2027 23:04:43 +0900
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 12/25] docs/interop/vhost-user-gpu: document socket
 lifetime
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
        qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>,
        Stefano Garzarella <sgarzare@redhat.com>,
        Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
        vhost-user@lists.linux.dev
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
 <20261230-issue-4848-v9-12-9f9056a52521@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261230-issue-4848-v9-12-9f9056a52521@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/30 19:08, Marc-André Lureau wrote:
> The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
> more than once, nor what happens to outstanding replies when the device
> stops. QEMU sends a new socket on each device start, and a front-end
> may also keep the socket across a restart, so the back-end has to
> replace the socket and discard stale replies.
> 
> Document both cases.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   docs/interop/vhost-user-gpu.rst | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)
> 
> diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
> index 6e65a1b78741..19836499044a 100644
> --- a/docs/interop/vhost-user-gpu.rst
> +++ b/docs/interop/vhost-user-gpu.rst
> @@ -187,6 +187,23 @@ New messages and communication changes are negotiated thanks to the
>   Communication
>   =============
>   
> +Socket lifetime
> +---------------
> +
> +The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
> +for example on each device start. The back-end must then stop using the
> +previous socket, including any reply it was waiting for.
> +
> +A new socket resets the protocol state: no protocol feature is
> +enabled. The back-end must negotiate the protocol features again on
> +the new socket.
> +
> +When the device is stopped, the front-end may close its end of the
> +socket or keep it for the next start. If it keeps it, replies to
> +requests sent before the stop may still arrive after it. The back-end
> +must consume and discard them, so they are not taken for the replies to
> +later requests.

The discard rule is too broad. On a retained socket, patch 8 
deliberately keeps an outstanding GET_PROTOCOL_FEATURES callback across 
queue stop. Its reply completes negotiation on that same socket. Please 
limit the requirement to replies for abandoned requests.

Regards,
Akihiko Odaki

> +
>   Message types
>   -------------
>   
> 

